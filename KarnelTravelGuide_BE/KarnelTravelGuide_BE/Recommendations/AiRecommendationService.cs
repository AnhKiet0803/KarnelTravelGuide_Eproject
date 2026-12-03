using System.Text.Json;
using Microsoft.Extensions.Caching.Memory;
using KarnelTravelGuide_BE.AI;

namespace KarnelTravelGuide_BE.Recommendations
{
    public sealed class AiRecommendationService
    {
        private const int CandidateCount = 30;
        private static readonly TimeSpan AiTimeout = TimeSpan.FromSeconds(8);
        private static readonly JsonSerializerOptions JsonOpts = new(JsonSerializerDefaults.Web);

        private readonly IAiService _ai;
        private readonly AiTravelerProfileBuilder _profiles;
        private readonly IMemoryCache _cache;
        private readonly ILogger<AiRecommendationService> _logger;

        public AiRecommendationService(
            IAiService ai,
            AiTravelerProfileBuilder profiles,
            IMemoryCache cache,
            ILogger<AiRecommendationService> logger)
        {
            _ai = ai;
            _profiles = profiles;
            _cache = cache;
            _logger = logger;
        }

        public async Task<RecommendationResponse> GetAsync(
            int? customerId,
            IReadOnlyList<RecentViewItemInput> recentViews,
            int count,
            CancellationToken ct)
        {
            var recentSignature = string.Join(
                ',',
                recentViews
                    .Take(10)
                    .Select(v => $"{v.ItemType.ToUpperInvariant()}_{v.ItemId}")
                    .Order()
            );

            var cacheKey = customerId is not null
                ? $"ktg_rec:c:{customerId}:{recentSignature}:{count}"
                : $"ktg_rec:a:{recentSignature}:{count}";

            if (_cache.TryGetValue(cacheKey, out RecommendationResponse? cached) && cached is not null)
            {
                return cached with { FromCache = true };
            }

            var profile = await _profiles.BuildAsync(customerId, recentViews, ct);
            var candidates = await _profiles.GetCandidatesAsync(profile, CandidateCount, ct);
            var candidateMap = candidates.ToDictionary(c => c.Key, StringComparer.OrdinalIgnoreCase);

            RecommendationResponse result;
            if (profile.IsEmpty || !_ai.IsConfigured)
            {
                result = ToResponse(FallbackPicks(candidates, profile, count), candidateMap, "fallback", null, null);
            }
            else
            {
                var aiOutcome = await TryAiAsync(profile, candidates, count, ct);
                result = aiOutcome is not null
                    ? ToResponse(aiOutcome.Value.Picks, candidateMap, "ai", aiOutcome.Value.Model, aiOutcome.Value.LatencyMs)
                    : ToResponse(FallbackPicks(candidates, profile, count), candidateMap, "fallback", null, null);
            }

            _cache.Set(
                cacheKey,
                result,
                result.Source == "ai" ? TimeSpan.FromMinutes(30) : TimeSpan.FromMinutes(2)
            );

            return result;
        }

        private async Task<(List<Pick> Picks, string Model, long LatencyMs)?> TryAiAsync(
            TravelerProfile profile,
            List<ExperienceBrief> candidates,
            int count,
            CancellationToken ct)
        {
            if (candidates.Count == 0) return null;

            using var cts = CancellationTokenSource.CreateLinkedTokenSource(ct);
            cts.CancelAfter(AiTimeout);

            try
            {
                var res = await _ai.GenerateAsync(
                    new AiRequest(
                        AiRecommendationPrompts.SystemInstruction,
                        AiRecommendationPrompts.User(profile, candidates, count),
                        AiRecommendationPrompts.Schema,
                        Temperature: 0.4
                    ),
                    cts.Token
                );

                var output = JsonSerializer.Deserialize<AiRecOutput>(res.Text, JsonOpts);
                var validKeys = candidates.Select(c => c.Key).ToHashSet(StringComparer.OrdinalIgnoreCase);
                var raw = output?.Items ?? new();

                var picks = raw
                    .Where(i => !string.IsNullOrWhiteSpace(i.Key)
                                && validKeys.Contains(i.Key!)
                                && !string.IsNullOrWhiteSpace(i.Reason))
                    .DistinctBy(i => i.Key!.ToUpperInvariant())
                    .Take(count)
                    .Select(i => new Pick(i.Key!.ToUpperInvariant(), Shorten(i.Reason!, 140)))
                    .ToList();

                if (raw.Count > picks.Count)
                {
                    _logger.LogWarning(
                        "Gemini AI returned {InvalidCount} invalid/hallucinated recommendation items",
                        raw.Count - picks.Count
                    );
                }

                // Backfill if AI returned fewer items than requested
                foreach (var c in candidates)
                {
                    if (picks.Count >= count) break;
                    if (picks.All(p => !string.Equals(p.Key, c.Key, StringComparison.OrdinalIgnoreCase)))
                    {
                        picks.Add(new Pick(c.Key, $"Highly rated {c.CategoryLabel} in {c.LocationName}"));
                    }
                }

                _logger.LogInformation(
                    "Karnel AI Recommendations succeeded. Prompt={Prompt} LatencyMs={Ms}",
                    AiRecommendationPrompts.Version,
                    res.LatencyMs
                );

                return (picks, res.Model, res.LatencyMs);
            }
            catch (AiServiceException ex)
            {
                _logger.LogWarning(ex, "AI Recommendation service error (StatusCode={Code}), using fallback", ex.StatusCode);
            }
            catch (JsonException ex)
            {
                _logger.LogWarning(ex, "AI Recommendation returned malformed JSON, using fallback");
            }
            catch (OperationCanceledException) when (!ct.IsCancellationRequested)
            {
                _logger.LogWarning("AI Recommendation exceeded {Sec}s timeout, using fallback", AiTimeout.TotalSeconds);
            }
            catch (Exception ex)
            {
                _logger.LogWarning(ex, "Unexpected error in AI Recommendation, using fallback");
            }

            return null;
        }

        private static List<Pick> FallbackPicks(List<ExperienceBrief> candidates, TravelerProfile profile, int count)
        {
            var lastViewed = profile.Viewed.FirstOrDefault() ?? profile.Booked.FirstOrDefault();
            return candidates
                .Take(count)
                .Select(c =>
                {
                    var reason = lastViewed != null && lastViewed.LocationId == c.LocationId
                        ? $"Recommended because you recently explored {c.LocationName}"
                        : $"Top-rated {c.CategoryLabel} in {c.LocationName} by Karnel travelers";
                    return new Pick(c.Key, reason);
                })
                .ToList();
        }

        private static RecommendationResponse ToResponse(
            List<Pick> picks,
            Dictionary<string, ExperienceBrief> candidateMap,
            string source,
            string? model,
            long? latencyMs)
        {
            var items = new List<RecommendedExperienceDto>();

            foreach (var p in picks)
            {
                if (!candidateMap.TryGetValue(p.Key, out var brief)) continue;

                var actionUrl = brief.ItemType == "TOUR"
                    ? $"/tours/{brief.ItemId}"
                    : brief.ItemType == "SPOT"
                    ? $"/destinations/{brief.ItemId}"
                    : $"/services/{brief.ItemId}";

                items.Add(new RecommendedExperienceDto(
                    brief.Key,
                    brief.ItemType,
                    brief.ItemId,
                    brief.Name,
                    brief.LocationName,
                    brief.CategoryLabel,
                    brief.PriceUsd,
                    brief.ImageUrl,
                    p.Reason,
                    actionUrl
                ));
            }

            return new RecommendationResponse(items, source, model, latencyMs);
        }

        private static string Shorten(string s, int max) =>
            s.Length <= max ? s.Trim() : s[..max].Trim() + "…";
    }
}
