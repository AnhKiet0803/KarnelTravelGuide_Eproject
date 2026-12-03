using System.ComponentModel.DataAnnotations;
using KarnelTravelGuide_BE.DTOs.Common;

namespace KarnelTravelGuide_BE.DTOs.ServiceProvider
{
    public class ServiceProviderDto
    {
        public int ProviderId { get; set; }
        public int LocationId { get; set; }
        public string? LocationName { get; set; }
        public string ServiceType { get; set; } = "Hotel";
        public string ProviderName { get; set; } = string.Empty;
        public int? StarRating { get; set; }
        public string Address { get; set; } = string.Empty;
        public string? Phone { get; set; }
        public string? Website { get; set; }
        public decimal? MinPrice { get; set; }
        public decimal? MaxPrice { get; set; }
        public string? ShortIntro { get; set; }
        public string? DetailedDescription { get; set; }
        public string? Amenities { get; set; }
        public string? CheckInOutPolicy { get; set; }
        public string? ThumbnailUrl { get; set; }
        public bool IsActive { get; set; }
        public DateTime CreatedAt { get; set; }
        public List<ServiceItemDto> ServiceItems { get; set; } = new List<ServiceItemDto>();
    }

    public class CreateUpdateServiceProviderDto
    {
        [Required]
        public int LocationId { get; set; }

        [Required]
        [MaxLength(20)]
        public string ServiceType { get; set; } = "Hotel"; // 'Hotel', 'Resort', 'Restaurant'

        [Required]
        [MaxLength(200)]
        public string ProviderName { get; set; } = string.Empty;

        [Range(1, 5)]
        public int? StarRating { get; set; }

        [Required]
        [MaxLength(255)]
        public string Address { get; set; } = string.Empty;

        [MaxLength(20)]
        public string? Phone { get; set; }

        [MaxLength(255)]
        public string? Website { get; set; }

        public decimal? MinPrice { get; set; }
        public decimal? MaxPrice { get; set; }

        [MaxLength(500)]
        public string? ShortIntro { get; set; }

        public string? DetailedDescription { get; set; }

        public string? Amenities { get; set; }

        [MaxLength(500)]
        public string? CheckInOutPolicy { get; set; }

        [MaxLength(500)]
        public string? ThumbnailUrl { get; set; }

        public bool IsActive { get; set; } = true;
    }

    public class ServiceProviderQueryParameters : QueryParameters
    {
        public int? LocationId { get; set; }
        public string? ServiceType { get; set; }
        public int? StarRating { get; set; }
    }

    public class ServiceItemDto
    {
        public int ItemId { get; set; }
        public int ProviderId { get; set; }
        public string ItemName { get; set; } = string.Empty;
        public string? Description { get; set; }
        public int Capacity { get; set; }
        public decimal BasePrice { get; set; }
        public int TotalQuantity { get; set; }
        public string? ImageUrl { get; set; }
        public bool IsActive { get; set; }
    }

    public class CreateUpdateServiceItemDto
    {
        [Required]
        public int ProviderId { get; set; }

        [Required]
        [MaxLength(150)]
        public string ItemName { get; set; } = string.Empty;

        [MaxLength(500)]
        public string? Description { get; set; }

        [Range(1, 100)]
        public int Capacity { get; set; } = 2;

        [Range(0, 1000000)]
        public decimal BasePrice { get; set; }

        [Range(0, 1000)]
        public int TotalQuantity { get; set; } = 1;

        [MaxLength(500)]
        public string? ImageUrl { get; set; }

        public bool IsActive { get; set; } = true;
    }

    public class RoomAvailabilityDto
    {
        public int ItemId { get; set; }
        public string ItemName { get; set; } = string.Empty;
        public string? Description { get; set; }
        public int Capacity { get; set; }
        public decimal BasePrice { get; set; }
        public int TotalQuantity { get; set; }
        public int BookedRooms { get; set; }
        public int AvailableRooms { get; set; }
    }
}
