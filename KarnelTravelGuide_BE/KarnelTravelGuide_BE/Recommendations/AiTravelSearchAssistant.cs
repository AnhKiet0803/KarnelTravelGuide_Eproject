using System.Text.Json;
using KarnelTravelGuide_BE.AI;
using KarnelTravelGuide_BE.Data;
using Microsoft.EntityFrameworkCore;

namespace KarnelTravelGuide_BE.Recommendations;

public sealed class AiTravelSearchAssistant(IAiService ai, KarnelTravelGuideDbContext db)
{
    private const string SystemInstruction = """
        Convert the user's natural-language travel search query into a JSON filter for Karnel Travel Guide.
        Rules:
        - serviceCategory: ONLY "ALL", "TOUR", "HOTEL", "RESORT", "RESTAURANT", or "SPOT".
        - locationIds: Pick matching locationIds from the provided LOCATIONS list, or empty array [] if not specified.
        - minPriceUsd / maxPriceUsd: Price range in USD (0 if no minimum, 0 if no maximum limit).
        - minStarRating: 1 to 5 if the user specifies star rating (e.g. "5 sao" -> 5), or null.
        - keywords: Short array of core keywords.
        - summaryLabel: A concise 1-sentence summary of the interpreted filter in the user's language.
        """;

    private const string FilterSchema = """
        {
          "type": "object",
          "properties": {
            "serviceCategory": {
              "type": "string",
              "enum": ["ALL", "TOUR", "HOTEL", "RESORT", "RESTAURANT", "SPOT"]
            },
            "locationIds": {
              "type": "array",
              "items": { "type": "integer" }
            },
            "minPriceUsd": { "type": "number" },
            "maxPriceUsd": { "type": "number" },
            "minStarRating": { "type": "integer", "nullable": true },
            "keywords": {
              "type": "array",
              "items": { "type": "string" }
            },
            "summaryLabel": { "type": "string" }
          },
          "required": ["serviceCategory", "locationIds", "minPriceUsd", "maxPriceUsd", "keywords", "summaryLabel"]
        }
        """;

    public async Task<(AiSearchFilter Filter, List<RecommendedExperienceDto> Items, string Source)> SearchAsync(
        string userQuery, CancellationToken ct = default)
    {
        var locations = await db.Locations
            .AsNoTracking()
            .Select(l => new { l.LocationId, l.LocationName, l.Region })
            .ToListAsync(ct);

        AiSearchFilter f;
        string source = "fallback";

        if (ai.IsConfigured)
        {
            try
            {
                var prompt = $"LOCATIONS: {JsonSerializer.Serialize(locations)}\nUSER QUERY: {userQuery}";
                var res = await ai.GenerateAsync(
                    new AiRequest(SystemInstruction, prompt, FilterSchema, Temperature: 0.1, MaxOutputTokens: 350),
                    ct);

                var parsed = JsonSerializer.Deserialize<AiSearchFilter>(
                    res.Text,
                    new JsonSerializerOptions { PropertyNameCaseInsensitive = true });

                if (parsed is not null)
                {
                    f = parsed;
                    source = "ai";
                }
                else
                {
                    f = BuildHeuristicFilter(userQuery, locations.Select(l => (l.LocationId, l.LocationName)).ToList());
                }
            }
            catch
            {
                f = BuildHeuristicFilter(userQuery, locations.Select(l => (l.LocationId, l.LocationName)).ToList());
            }
        }
        else
        {
            f = BuildHeuristicFilter(userQuery, locations.Select(l => (l.LocationId, l.LocationName)).ToList());
        }

        // Validate bounds before running LINQ
        if (f.MinPriceUsd < 0) f.MinPriceUsd = 0;
        if (f.MaxPriceUsd < 0) f.MaxPriceUsd = 0;
        if (f.MaxPriceUsd > 0 && f.MinPriceUsd > f.MaxPriceUsd)
        {
            (f.MinPriceUsd, f.MaxPriceUsd) = (f.MaxPriceUsd, f.MinPriceUsd);
        }

        var validLocationIds = locations.Select(l => l.LocationId).ToHashSet();
        var locFilter = (f.LocationIds ?? new List<int>()).Where(validLocationIds.Contains).ToList();
        f.LocationIds = locFilter;

        var cat = (f.ServiceCategory ?? "ALL").ToUpperInvariant();
        var results = new List<RecommendedExperienceDto>();

        // 1. Tours
        if (cat is "ALL" or "TOUR")
        {
            var tq = db.TourPackages.AsNoTracking().Where(t => t.IsActive);

            if (locFilter.Count > 0)
                tq = tq.Where(t => locFilter.Contains(t.DestinationLocationId));

            if (f.MinPriceUsd > 0)
                tq = tq.Where(t => t.StandardPrice >= f.MinPriceUsd);

            if (f.MaxPriceUsd > 0)
                tq = tq.Where(t => t.StandardPrice <= f.MaxPriceUsd);

            var tours = await tq
                .OrderByDescending(t => t.IsFeatured)
                .ThenBy(t => t.StandardPrice)
                .Take(8)
                .Select(t => new RecommendedExperienceDto(
                    $"TOUR_{t.TourId}",
                    "TOUR",
                    t.TourId,
                    t.TourName,
                    t.DestinationLocation != null ? t.DestinationLocation.LocationName : "Vietnam",
                    $"Guided Tour · {t.DurationLabel}",
                    t.StandardPrice,
                    t.ThumbnailUrl,
                    t.ShortIntro ?? "Curated guided tour experience",
                    $"/tours/{t.TourId}"))
                .ToListAsync(ct);

            results.AddRange(tours);
        }

        // 2. ServiceProviders (Hotel, Resort, Restaurant)
        if (cat is "ALL" or "HOTEL" or "RESORT" or "RESTAURANT")
        {
            var pq = db.ServiceProviders.AsNoTracking().Where(p => p.IsActive);

            if (cat is "HOTEL" or "RESORT" or "RESTAURANT")
            {
                var st = cat switch
                {
                    "HOTEL" => "Hotel",
                    "RESORT" => "Resort",
                    _ => "Restaurant"
                };
                pq = pq.Where(p => p.ServiceType == st);
            }

            if (locFilter.Count > 0)
                pq = pq.Where(p => locFilter.Contains(p.LocationId));

            if (f.MinStarRating is >= 1 and <= 5)
                pq = pq.Where(p => p.StarRating >= f.MinStarRating);

            if (f.MaxPriceUsd > 0)
                pq = pq.Where(p =>
                    (p.MinPrice != null && p.MinPrice <= f.MaxPriceUsd) ||
                    p.ServiceItems.Any(r => r.BasePrice <= f.MaxPriceUsd));

            var stays = await pq
                .OrderByDescending(p => p.StarRating)
                .Take(8)
                .Select(p => new RecommendedExperienceDto(
                    $"PROVIDER_{p.ProviderId}",
                    "PROVIDER",
                    p.ProviderId,
                    p.ProviderName,
                    p.Location != null ? p.Location.LocationName : p.Address,
                    p.StarRating != null ? $"{p.StarRating}★ {p.ServiceType}" : p.ServiceType,
                    p.MinPrice ?? (p.ServiceItems.Where(r => r.IsActive).Select(r => (decimal?)r.BasePrice).Min() ?? 45m),
                    p.ThumbnailUrl,
                    p.ShortIntro ?? $"{p.ServiceType} in {p.Address}",
                    $"/services/{p.ProviderId}"))
                .ToListAsync(ct);

            results.AddRange(stays);
        }

        // 3. TouristSpots
        if (cat is "ALL" or "SPOT")
        {
            var sq = db.TouristSpots.AsNoTracking().AsQueryable();

            if (locFilter.Count > 0)
                sq = sq.Where(s => locFilter.Contains(s.LocationId));

            var spots = await sq
                .OrderByDescending(s => s.IsFeatured)
                .Take(6)
                .Select(s => new RecommendedExperienceDto(
                    $"SPOT_{s.SpotId}",
                    "SPOT",
                    s.SpotId,
                    s.SpotName,
                    s.Location != null ? s.Location.LocationName : (s.AddressDetail ?? "Vietnam"),
                    "Tourist Spot",
                    0m,
                    s.ThumbnailUrl,
                    s.ShortSummary ?? "Must-visit destination",
                    $"/destinations/{s.SpotId}"))
                .ToListAsync(ct);

            results.AddRange(spots);
        }

        return (f, results, source);
    }

    private static AiSearchFilter BuildHeuristicFilter(
        string raw, List<(int Id, string Name)> locations)
    {
        var lower = raw.ToLowerInvariant();
        var category = "ALL";
        if (lower.Contains("resort")) category = "RESORT";
        else if (lower.Contains("khách sạn") || lower.Contains("hotel")) category = "HOTEL";
        else if (lower.Contains("nhà hàng") || lower.Contains("restaurant") || lower.Contains("ăn")) category = "RESTAURANT";
        else if (lower.Contains("tour")) category = "TOUR";
        else if (lower.Contains("điểm") || lower.Contains("spot") || lower.Contains("tham quan")) category = "SPOT";

        var matchedLocIds = new List<int>();
        var aliasMap = new Dictionary<string, string>
        {
            ["hạ long"] = "Ha Long", ["ha long"] = "Ha Long", ["quảng ninh"] = "Quang Ninh",
            ["sa pa"] = "Sa Pa", ["sapa"] = "Sa Pa", ["lào cai"] = "Lao Cai",
            ["đà nẵng"] = "Da Nang", ["da nang"] = "Da Nang",
            ["hội an"] = "Hoi An", ["hoi an"] = "Hoi An",
            ["phú quốc"] = "Phu Quoc", ["phu quoc"] = "Phu Quoc", ["kiên giang"] = "Kien Giang",
            ["huế"] = "Hue", ["hue"] = "Hue",
            ["nha trang"] = "Nha Trang", ["khánh hòa"] = "Khanh Hoa",
            ["đà lạt"] = "Da Lat", ["da lat"] = "Da Lat",
            ["ninh bình"] = "Ninh Binh", ["ninh binh"] = "Ninh Binh",
            ["hà nội"] = "Hanoi", ["hanoi"] = "Hanoi",
            ["hồ chí minh"] = "Ho Chi Minh", ["sài gòn"] = "Ho Chi Minh"
        };

        foreach (var loc in locations)
        {
            if (lower.Contains(loc.Name.ToLowerInvariant()))
                matchedLocIds.Add(loc.Id);
        }

        foreach (var kv in aliasMap)
        {
            if (lower.Contains(kv.Key))
            {
                foreach (var loc in locations)
                {
                    if (loc.Name.Contains(kv.Value, StringComparison.OrdinalIgnoreCase) && !matchedLocIds.Contains(loc.Id))
                        matchedLocIds.Add(loc.Id);
                }
            }
        }

        int? minStars = null;
        for (int star = 5; star >= 1; star--)
        {
            if (lower.Contains($"{star} sao") || lower.Contains($"{star}-star") || lower.Contains($"{star} star"))
            {
                minStars = star;
                break;
            }
        }

        decimal maxPrice = 0;
        var priceMatch = System.Text.RegularExpressions.Regex.Match(lower, @"(\d+)\s*(usd|\$|đô)");
        if (priceMatch.Success && decimal.TryParse(priceMatch.Groups[1].Value, out var p))
        {
            maxPrice = p;
        }

        return new AiSearchFilter
        {
            ServiceCategory = category,
            LocationIds = matchedLocIds,
            MinPriceUsd = 0,
            MaxPriceUsd = maxPrice,
            MinStarRating = minStars,
            Keywords = [raw.Trim()],
            SummaryLabel = $"Service filtering {category}" + (maxPrice > 0 ? $" below ${maxPrice} USD" : "") + (minStars.HasValue ? $" from {minStars}★" : "")
        };
    }
}
