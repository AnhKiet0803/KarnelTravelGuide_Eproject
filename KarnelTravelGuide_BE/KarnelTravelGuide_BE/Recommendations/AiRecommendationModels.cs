using System.ComponentModel.DataAnnotations;

namespace KarnelTravelGuide_BE.Recommendations
{
    public sealed record ExperienceBrief(
        string Key,        // e.g. "TOUR_1", "PROVIDER_5"
        string ItemType,   // "TOUR" | "PROVIDER" | "SPOT"
        int ItemId,
        string Name,
        int LocationId,
        string LocationName,
        string CategoryLabel,
        decimal PriceUsd,
        string? Tags,
        string? ImageUrl
    );

    public sealed record TravelerProfile(
        List<ExperienceBrief> Booked,
        List<ExperienceBrief> Viewed,
        decimal? AvgSpendUsd
    )
    {
        public bool IsEmpty => Booked.Count == 0 && Viewed.Count == 0;
    }

    public sealed class RecentViewItemInput
    {
        public string ItemType { get; set; } = "TOUR"; // "TOUR" | "PROVIDER" | "SPOT"
        public int ItemId { get; set; }
    }

    public sealed class TrackViewRequest
    {
        [Required]
        [MaxLength(20)]
        public string ItemType { get; set; } = "TOUR";

        [Required]
        public int ItemId { get; set; }
    }

    public sealed class RecommendationRequest
    {
        [MaxLength(20)]
        public List<RecentViewItemInput> RecentlyViewed { get; set; } = new();

        [Range(1, 12)]
        public int Count { get; set; } = 6;
    }

    public sealed record RecommendedExperienceDto(
        string Key,
        string ItemType,
        int ItemId,
        string Name,
        string LocationName,
        string CategoryLabel,
        decimal PriceUsd,
        string? ImageUrl,
        string Reason,
        string ActionUrl
    );

    public sealed record RecommendationResponse(
        List<RecommendedExperienceDto> Items,
        string Source,      // "ai" | "fallback"
        string? Model,
        long? LatencyMs,
        bool FromCache = false
    );

    // Untrusted JSON shape from Gemini
    public sealed class AiRecItem
    {
        public string? Key { get; set; }
        public string? Reason { get; set; }
    }

    public sealed class AiRecOutput
    {
        public List<AiRecItem>? Items { get; set; }
    }

    internal sealed record Pick(string Key, string Reason);

    // Natural Language AI Search Models
    public sealed class AiSearchRequest
    {
        [Required]
        [StringLength(300, MinimumLength = 2)]
        public string Query { get; set; } = string.Empty;
    }

    public sealed class AiSearchFilter
    {
        public string ServiceCategory { get; set; } = "ALL"; // "ALL" | "TOUR" | "HOTEL" | "RESORT" | "RESTAURANT" | "SPOT"
        public List<int>? LocationIds { get; set; }
        public decimal MinPriceUsd { get; set; }
        public decimal MaxPriceUsd { get; set; }
        public int? MinStarRating { get; set; }
        public List<string>? Keywords { get; set; }
        public string? SummaryLabel { get; set; }
    }
}
