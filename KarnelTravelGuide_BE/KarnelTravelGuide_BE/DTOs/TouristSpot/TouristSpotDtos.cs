using System.ComponentModel.DataAnnotations;
using KarnelTravelGuide_BE.DTOs.Category;
using KarnelTravelGuide_BE.DTOs.Common;
using KarnelTravelGuide_BE.DTOs.Location;

namespace KarnelTravelGuide_BE.DTOs.TouristSpot
{
    public class TouristSpotDto
    {
        public int SpotId { get; set; }
        public int LocationId { get; set; }
        public string? LocationName { get; set; }
        public int CategoryId { get; set; }
        public string? CategoryName { get; set; }
        public string SpotName { get; set; } = string.Empty;
        public string? ThumbnailUrl { get; set; }
        public string? ShortSummary { get; set; }
        public string? DetailedArticle { get; set; }
        public string? OpeningHours { get; set; }
        public string? TicketPriceInfo { get; set; }
        public string? AddressDetail { get; set; }
        public bool IsFeatured { get; set; }
        public DateTime CreatedAt { get; set; }
    }

    public class CreateUpdateTouristSpotDto
    {
        [Required]
        public int LocationId { get; set; }

        [Required]
        public int CategoryId { get; set; }

        [Required]
        [MaxLength(200)]
        public string SpotName { get; set; } = string.Empty;

        [MaxLength(500)]
        public string? ThumbnailUrl { get; set; }

        [MaxLength(500)]
        public string? ShortSummary { get; set; }

        public string? DetailedArticle { get; set; }

        [MaxLength(100)]
        public string? OpeningHours { get; set; }

        [MaxLength(150)]
        public string? TicketPriceInfo { get; set; }

        [MaxLength(255)]
        public string? AddressDetail { get; set; }

        public bool IsFeatured { get; set; } = false;
    }

    public class TouristSpotQueryParameters : QueryParameters
    {
        public int? LocationId { get; set; }
        public int? CategoryId { get; set; }
        public bool? IsFeatured { get; set; }
    }
}
