using System.Text.Json;
using Google.GenAI;
using KarnelTravelGuide_BE.Options;
using Microsoft.Extensions.Options;
using GenAI = Google.GenAI.Types;

namespace KarnelTravelGuide_BE.Assistant;

public sealed class AiKarnelAssistantService
{
    private const int MaxRounds = 5;

    private const string SystemInstruction = """
        You are the official AI Travel Assistant for Karnel Travels (Karnel Travel Guide).
        Mandatory rules:
        1. All information regarding Tour packages, Hotels/Resorts/Restaurants, Transport schedules, Tourist spots, Promotions, and Bookings MUST be retrieved from the provided functions. Strictly do not fabricate tour names, USD prices, available slots, or booking codes.
        2. If multiple pieces of information are needed (e.g., searching for both tours and hotels or checking promotions), call the corresponding functions.
        3. When recommending services to customers, always clearly state the Service Name, Location, Price (USD), and Available slots/rooms so customers can easily choose.
        4. Do not ask for the customer's account ID; the system automatically authenticates the user when calling getMyBookings.
        5. Respond in a friendly, concise, and well-structured manner in English or Vietnamese depending on the traveler's question.
        6. STRICT FORMATTING RULE: Never use Markdown asterisks (* or **) or backticks (`). Format each item clearly across separate lines (e.g., Numbered item title on one line, then Duration/Location and Price on new lines below it).
        """;

    private static readonly JsonSerializerOptions JsonOpts = new()
    {
        PropertyNamingPolicy = JsonNamingPolicy.CamelCase
    };

    private readonly Client? _client;
    private readonly GeminiAiOptions _opt;
    private readonly AiKarnelFunctions _fns;
    private readonly ILogger<AiKarnelAssistantService> _log;

    public AiKarnelAssistantService(
        IOptions<GeminiAiOptions> opt,
        AiKarnelFunctions fns,
        ILogger<AiKarnelAssistantService> log)
    {
        _opt = opt.Value;
        _fns = fns;
        _log = log;

        if (!string.IsNullOrWhiteSpace(_opt.ApiKey))
        {
            _client = new Client(
                apiKey: _opt.ApiKey,
                httpOptions: new GenAI.HttpOptions { Timeout = _opt.TimeoutSeconds * 1000 });
        }
    }

    public async Task<AiAssistantResponse> AskAsync(
        string userMessage, int? customerId, CancellationToken ct = default)
    {
        var steps = new List<AiToolStep>();

        if (_client is null)
        {
            return await BuildLocalFallbackAnswerAsync(userMessage, customerId, steps, ct);
        }

        var contents = new List<GenAI.Content>
        {
            new()
            {
                Role = "user",
                Parts = [new GenAI.Part { Text = userMessage }]
            }
        };

        var todayPrompt = $"{SystemInstruction}\n\nCurrent local date in Vietnam (GMT+7): {DateTime.Now:yyyy-MM-dd}. Always resolve relative dates like 'tomorrow', 'next week', or '25/12' based on this date. When looking up a booking, always state the departure/service date, return date (if any), tour/service name, and status clearly.";

        var config = new GenAI.GenerateContentConfig
        {
            SystemInstruction = new GenAI.Content
            {
                Parts = [new GenAI.Part { Text = todayPrompt }]
            },
            Tools = [AiKarnelTools.All],
            Temperature = 0.2f,
            MaxOutputTokens = 800
        };

        for (var round = 0; round < MaxRounds; round++)
        {
            GenAI.GenerateContentResponse response;
            try
            {
                response = await _client.Models.GenerateContentAsync(
                    model: _opt.Model, contents: contents, config: config, cancellationToken: ct);
            }
            catch (OperationCanceledException) when (!ct.IsCancellationRequested)
            {
                return await BuildLocalFallbackAnswerAsync(userMessage, customerId, steps, ct);
            }
            catch (Exception ex)
            {
                _log.LogWarning(ex, "Gemini Function Calling round {Round} failed, switching to local DB fallback", round);
                return await BuildLocalFallbackAnswerAsync(userMessage, customerId, steps, ct);
            }

            var modelContent = response.Candidates?.FirstOrDefault()?.Content;
            if (modelContent?.Parts is null or { Count: 0 })
                return new AiAssistantResponse("I don't have a suitable answer yet.", steps, IsError: true);

            contents.Add(modelContent);

            var functionCalls = modelContent.Parts
                .Where(p => p.FunctionCall is not null)
                .Select(p => p.FunctionCall!)
                .ToList();

            if (functionCalls.Count == 0)
            {
                var answer = CleanPlainText(string.Concat(modelContent.Parts.Select(p => p.Text)).Trim());
                return new AiAssistantResponse(answer, steps);
            }

            var responseParts = new List<GenAI.Part>(functionCalls.Count);
            foreach (var call in functionCalls)
            {
                var name = call.Name ?? string.Empty;
                var args = call.Args ?? new Dictionary<string, object>();

                _log.LogInformation("Gemini calling tool {Tool} (round {Round})", name, round + 1);
                steps.Add(new AiToolStep(name, args.ToDictionary(k => k.Key, v => (object?)v.Value)));

                var result = await DispatchAsync(name, args, customerId, ct);

                responseParts.Add(new GenAI.Part
                {
                    FunctionResponse = new GenAI.FunctionResponse
                    {
                        Name = name,
                        Id = call.Id,
                        Response = ToDictionary(result)
                    }
                });
            }

            contents.Add(new GenAI.Content { Role = "user", Parts = responseParts });
        }

        return new AiAssistantResponse(
            "Your request requires too many lookup steps. Please ask more specifically about a location or service.",
            steps, IsError: true);
    }

    private async Task<object> DispatchAsync(
        string name, IDictionary<string, object> args, int? customerId, CancellationToken ct)
    {
        try
        {
            return name switch
            {
                "searchTours" => await _fns.SearchToursAsync(
                    GetString(args, "keyword"),
                    GetString(args, "destination"),
                    GetDecimal(args, "maxPriceUsd"),
                    GetString(args, "departureDate"), ct),

                "searchStaysAndDining" => await _fns.SearchStaysAndDiningAsync(
                    GetString(args, "location"),
                    GetString(args, "serviceType"),
                    GetDecimal(args, "maxPriceUsd"),
                    GetInt(args, "minStarRating"), ct),

                "searchTransportSchedules" => await _fns.SearchTransportSchedulesAsync(
                    GetString(args, "fromLocation"),
                    GetString(args, "toLocation"),
                    GetString(args, "departureDate"), ct),

                "searchTouristSpots" => await _fns.SearchTouristSpotsAsync(
                    GetString(args, "location"),
                    GetString(args, "keyword"), ct),

                "getActivePromotions" => await _fns.GetActivePromotionsAsync(ct),

                "getMyBookings" => await _fns.GetMyBookingsAsync(
                    customerId, GetInt(args, "days") ?? 60, ct),

                "lookupBookingByCode" => await _fns.LookupBookingByCodeAsync(
                    GetString(args, "bookingCode") ?? "", customerId, ct),

                _ => new { error = $"Function '{name}' is not supported." }
            };
        }
        catch (Exception ex)
        {
            _log.LogError(ex, "Tool {Tool} execution failed", name);
            return new { error = "Unable to retrieve data at the moment." };
        }
    }

    private async Task<AiAssistantResponse> BuildLocalFallbackAnswerAsync(
        string userMessage, int? customerId, List<AiToolStep> steps, CancellationToken ct)
    {
        var lower = userMessage.ToLowerInvariant();
        string? dest = ExtractDestination(lower);
        decimal? maxPrice = ExtractPrice(lower);
        string? requestedDate = ExtractDate(lower);

        // 1. Booking Code Lookup
        var bkMatch = System.Text.RegularExpressions.Regex.Match(userMessage, @"\b(BK[A-Z0-9\-]+)\b", System.Text.RegularExpressions.RegexOptions.IgnoreCase);
        if (bkMatch.Success)
        {
            var code = bkMatch.Groups[1].Value.ToUpperInvariant();
            steps.Add(new AiToolStep("lookupBookingByCode", new Dictionary<string, object?> { ["bookingCode"] = code }));
            var res = await _fns.LookupBookingByCodeAsync(code, customerId, ct);
            var json = JsonSerializer.SerializeToElement(res, JsonOpts);
            if (json.TryGetProperty("error", out var err))
                return new AiAssistantResponse(err.GetString() ?? "Booking not found.", steps);

            var lines = new List<string>
            {
                $"Booking Details for {code}:",
                $"Departure / Service Date: {json.GetProperty("serviceStartDate").GetString()}",
                $"Booking Status: {json.GetProperty("status").GetString()}",
                $"Payment Status: {json.GetProperty("paymentStatus").GetString()}",
                $"Total Amount: ${json.GetProperty("finalAmount").GetDecimal():0.##} USD"
            };
            if (json.TryGetProperty("items", out var itemsEl) && itemsEl.ValueKind == JsonValueKind.Array)
            {
                foreach (var it in itemsEl.EnumerateArray())
                {
                    var tourName = it.TryGetProperty("tourName", out var tn) && tn.ValueKind == JsonValueKind.String ? tn.GetString() : null;
                    var routeName = it.TryGetProperty("routeName", out var rn) && rn.ValueKind == JsonValueKind.String ? rn.GetString() : null;
                    var stayItem = it.TryGetProperty("stayItem", out var si) && si.ValueKind == JsonValueKind.String ? si.GetString() : null;
                    var depDate = it.TryGetProperty("departureDate", out var dd) && dd.ValueKind == JsonValueKind.String ? dd.GetString() : null;
                    var retDate = it.TryGetProperty("returnDate", out var rd) && rd.ValueKind == JsonValueKind.String ? rd.GetString() : null;
                    var depTime = it.TryGetProperty("departureTime", out var dt) && dt.ValueKind == JsonValueKind.String ? dt.GetString() : null;
                    var label = tourName ?? routeName ?? stayItem ?? it.GetProperty("serviceType").GetString();
                    var dateRange = depDate != null
                        ? (retDate != null ? $"{depDate} → {retDate}" : (depTime != null ? $"{depDate} {depTime}" : depDate))
                        : null;
                    lines.Add($"\n• {label} (Qty: {it.GetProperty("quantity").GetInt32()})" + (dateRange != null ? $"\n  Schedule: {dateRange}" : ""));
                }
            }
            return new AiAssistantResponse(string.Join("\n", lines), steps);
        }

        // 2. My Bookings
        if (lower.Contains("đơn đặt") || lower.Contains("my booking") || lower.Contains("recent booking") || lower.Contains("đơn của tôi") || lower.Contains("lịch sử đặt"))
        {
            steps.Add(new AiToolStep("getMyBookings", new Dictionary<string, object?> { ["days"] = 60 }));
            var res = await _fns.GetMyBookingsAsync(customerId, 60, ct);
            var json = JsonSerializer.SerializeToElement(res, JsonOpts);
            if (json.TryGetProperty("error", out var err))
                return new AiAssistantResponse(err.GetString() ?? "Please log in to view your bookings.", steps);

            var list = json.GetProperty("bookings");
            if (list.GetArrayLength() == 0)
                return new AiAssistantResponse("You have no bookings in the last 60 days.", steps);

            var lines = new List<string> { "Your Recent Bookings:" };
            var idx = 1;
            foreach (var b in list.EnumerateArray())
            {
                lines.Add($"\n{idx}. Booking Code: {b.GetProperty("bookingCode").GetString()}\nDeparture / Service Date: {b.GetProperty("serviceStartDate").GetString()}\nStatus: {b.GetProperty("status").GetString()} | Payment: {b.GetProperty("paymentStatus").GetString()}\nTotal: ${b.GetProperty("finalAmount").GetDecimal():0.##} USD");
                idx++;
            }
            return new AiAssistantResponse(string.Join("\n", lines), steps);
        }

        // 3. Promotions
        if (lower.Contains("khuyến mãi") || lower.Contains("giảm giá") || lower.Contains("voucher") || lower.Contains("promo") || lower.Contains("discount") || lower.Contains("ưu đãi"))
        {
            steps.Add(new AiToolStep("getActivePromotions", new Dictionary<string, object?>()));
            var res = await _fns.GetActivePromotionsAsync(ct);
            var json = JsonSerializer.SerializeToElement(res, JsonOpts);
            var list = json.GetProperty("promotions");
            if (list.GetArrayLength() == 0)
                return new AiAssistantResponse("There are currently no active promotions available.", steps);

            var lines = new List<string> { "Active Promotions at Karnel Travels:" };
            var idx = 1;
            foreach (var p in list.EnumerateArray())
            {
                lines.Add($"\n{idx}. {p.GetProperty("promoTitle").GetString()}\nDiscount: {p.GetProperty("discountPercentage").GetDecimal():0.#}% off\nApplicable to: {p.GetProperty("applicableServiceType").GetString()}\nValid until: {p.GetProperty("validUntil").GetString()}");
                idx++;
            }
            return new AiAssistantResponse(string.Join("\n", lines), steps);
        }

        // 4. Transport schedules
        if (lower.Contains("xe ") || lower.Contains("tuyến") || lower.Contains("limousine") || lower.Contains("bus") || lower.Contains("schedule") || lower.Contains("transport") || lower.Contains("vé xe") || lower.Contains("di chuyển"))
        {
            steps.Add(new AiToolStep("searchTransportSchedules", new Dictionary<string, object?>
            {
                ["toLocation"] = dest,
                ["departureDate"] = requestedDate
            }));
            var res = await _fns.SearchTransportSchedulesAsync(null, dest, requestedDate, ct);
            var json = JsonSerializer.SerializeToElement(res, JsonOpts);
            var list = json.GetProperty("schedules");
            if (list.GetArrayLength() == 0)
            {
                var note = json.TryGetProperty("note", out var n) && n.ValueKind == JsonValueKind.String ? n.GetString() : null;
                return new AiAssistantResponse(note ?? "No upcoming transport schedules found matching your requested route.", steps);
            }

            var header = requestedDate != null && json.TryGetProperty("exactDateMatched", out var em) && !em.GetBoolean()
                ? $"No exact trips on {requestedDate}. Nearest upcoming Transport Schedules:"
                : "Available Upcoming Transport Schedules:";
            var lines = new List<string> { header };
            var idx = 1;
            foreach (var s in list.EnumerateArray())
            {
                lines.Add($"\n{idx}. {s.GetProperty("from").GetString()} → {s.GetProperty("to").GetString()}\nVehicle: {s.GetProperty("vehicleName").GetString()}\nDeparture: {s.GetProperty("departureDate").GetString()} at {s.GetProperty("departureTime").GetString()}\nTicket Price: ${s.GetProperty("priceUsd").GetDecimal():0.##} USD ({s.GetProperty("availableSeats").GetInt32()} seats available)");
                idx++;
            }
            return new AiAssistantResponse(string.Join("\n", lines), steps);
        }

        // 5. Stays & Dining
        if (lower.Contains("khách sạn") || lower.Contains("resort") || lower.Contains("nhà hàng") || lower.Contains("hotel") || lower.Contains("phòng"))
        {
            string? sType = lower.Contains("resort") ? "Resort" : lower.Contains("nhà hàng") ? "Restaurant" : lower.Contains("khách sạn") || lower.Contains("hotel") ? "Hotel" : null;
            steps.Add(new AiToolStep("searchStaysAndDining", new Dictionary<string, object?>
            {
                ["location"] = dest,
                ["serviceType"] = sType,
                ["maxPriceUsd"] = maxPrice
            }));
            var res = await _fns.SearchStaysAndDiningAsync(dest, sType, maxPrice, null, ct);
            var json = JsonSerializer.SerializeToElement(res, JsonOpts);
            var list = json.GetProperty("providers");
            if (list.GetArrayLength() == 0)
                return new AiAssistantResponse("No hotels or resorts found matching your criteria.", steps);

            var lines = new List<string> { "Stays & Dining Recommendations:" };
            var idx = 1;
            foreach (var p in list.EnumerateArray())
            {
                lines.Add($"\n{idx}. {p.GetProperty("providerName").GetString()}\nCategory: {p.GetProperty("providerType").GetString()} ({p.GetProperty("starRating").GetInt32()} Stars)\nLocation: {p.GetProperty("city").GetString()}");
                idx++;
            }
            return new AiAssistantResponse(string.Join("\n", lines), steps);
        }

        // 6. Default: Search Tours
        steps.Add(new AiToolStep("searchTours", new Dictionary<string, object?>
        {
            ["destination"] = dest,
            ["maxPriceUsd"] = maxPrice,
            ["departureDate"] = requestedDate
        }));
        var tourRes = await _fns.SearchToursAsync(null, dest, maxPrice, requestedDate, ct);
        var tourJson = JsonSerializer.SerializeToElement(tourRes, JsonOpts);
        var tours = tourJson.GetProperty("tours");
        if (tours.GetArrayLength() == 0)
            return new AiAssistantResponse("No tour packages found matching your criteria. You can try searching for other destinations like Ha Long, Da Nang, Phu Quoc, or Sa Pa!", steps);

        var tourLines = new List<string> { "Matching Tour Packages Currently Available:" };
        var tourIdx = 1;
        foreach (var t in tours.EnumerateArray())
        {
            tourLines.Add($"\n{tourIdx}. {t.GetProperty("tourName").GetString()}\nDuration: {t.GetProperty("durationDays").GetInt32()} days\nPrice: Starting from ${t.GetProperty("basePriceUsd").GetDecimal():0.##} USD");
            tourIdx++;
        }
        return new AiAssistantResponse(string.Join("\n", tourLines), steps);
    }

    private static string CleanPlainText(string raw)
    {
        if (string.IsNullOrWhiteSpace(raw)) return string.Empty;
        return raw
            .Replace("**", "")
            .Replace("`", "")
            .Replace("\r\n", "\n");
    }

    private static string? ExtractDestination(string lower)
    {
        var map = new Dictionary<string, string>
        {
            ["hạ long"] = "Ha Long",
            ["ha long"] = "Ha Long",
            ["sa pa"] = "Sa Pa",
            ["sapa"] = "Sa Pa",
            ["đà nẵng"] = "Da Nang",
            ["da nang"] = "Da Nang",
            ["hội an"] = "Hoi An",
            ["hoi an"] = "Hoi An",
            ["phú quốc"] = "Phu Quoc",
            ["phu quoc"] = "Phu Quoc",
            ["huế"] = "Hue",
            ["hue"] = "Hue",
            ["nha trang"] = "Nha Trang",
            ["đà lạt"] = "Da Lat",
            ["da lat"] = "Da Lat",
            ["ninh bình"] = "Ninh Binh",
            ["ninh binh"] = "Ninh Binh",
            ["hà nội"] = "Hanoi",
            ["hanoi"] = "Hanoi"
        };
        foreach (var kv in map)
        {
            if (lower.Contains(kv.Key)) return kv.Value;
        }
        return null;
    }

    private static decimal? ExtractPrice(string lower)
    {
        var m = System.Text.RegularExpressions.Regex.Match(lower, @"(\d+)\s*(usd|\$|đô)");
        if (m.Success && decimal.TryParse(m.Groups[1].Value, out var val))
            return val;
        return null;
    }

    private static string? ExtractDate(string lower)
    {
        // Match YYYY-MM-DD
        var iso = System.Text.RegularExpressions.Regex.Match(lower, @"\b(20\d{2})-(\d{1,2})-(\d{1,2})\b");
        if (iso.Success &&
            int.TryParse(iso.Groups[1].Value, out var y1) &&
            int.TryParse(iso.Groups[2].Value, out var m1) &&
            int.TryParse(iso.Groups[3].Value, out var d1))
        {
            try { return new DateOnly(y1, m1, d1).ToString("yyyy-MM-dd"); } catch { }
        }

        // Match DD/MM/YYYY or DD-MM-YYYY or DD/MM
        var dmy = System.Text.RegularExpressions.Regex.Match(lower, @"\b(\d{1,2})[\/\-](\d{1,2})(?:[\/\-](20\d{2}))?\b");
        if (dmy.Success &&
            int.TryParse(dmy.Groups[1].Value, out var d2) &&
            int.TryParse(dmy.Groups[2].Value, out var m2))
        {
            var today = DateOnly.FromDateTime(DateTime.Now);
            var y2 = dmy.Groups[3].Success && int.TryParse(dmy.Groups[3].Value, out var parsedY)
                ? parsedY
                : (m2 < today.Month ? today.Year + 1 : today.Year);
            try { return new DateOnly(y2, m2, d2).ToString("yyyy-MM-dd"); } catch { }
        }

        return null;
    }

    private static Dictionary<string, object> ToDictionary(object result)
    {
        var element = JsonSerializer.SerializeToElement(result, JsonOpts);
        return new Dictionary<string, object> { ["result"] = element };
    }

    private static string? GetString(IDictionary<string, object> a, string key) =>
        a.TryGetValue(key, out var v) && v is not null
            ? (v is JsonElement je ? je.ToString() : v.ToString())
            : null;

    private static int? GetInt(IDictionary<string, object> a, string key)
    {
        if (!a.TryGetValue(key, out var v) || v is null) return null;
        return v switch
        {
            JsonElement { ValueKind: JsonValueKind.Number } je when je.TryGetInt32(out var i) => i,
            int i => i,
            long l => (int)l,
            double d => (int)d,
            _ when int.TryParse(v.ToString(), out var parsed) => parsed,
            _ => null
        };
    }

    private static decimal? GetDecimal(IDictionary<string, object> a, string key)
    {
        if (!a.TryGetValue(key, out var v) || v is null) return null;
        return v switch
        {
            JsonElement { ValueKind: JsonValueKind.Number } je when je.TryGetDecimal(out var d) => d,
            decimal d => d,
            double d => (decimal)d,
            int i => i,
            _ when decimal.TryParse(v.ToString(), out var parsed) => parsed,
            _ => null
        };
    }
}