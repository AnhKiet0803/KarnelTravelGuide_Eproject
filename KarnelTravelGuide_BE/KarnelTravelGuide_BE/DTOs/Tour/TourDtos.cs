using System.ComponentModel.DataAnnotations;
using KarnelTravelGuide_BE.DTOs.Common;

namespace KarnelTravelGuide_BE.DTOs.Tour
{
    public class TourPackageDto
    {
        public int TourId { get; set; }
        public string TourCode { get; set; } = string.Empty;
        public string TourName { get; set; } = string.Empty;
        public int DepartureLocationId { get; set; }
        public string? DepartureLocationName { get; set; }
        public int DestinationLocationId { get; set; }
        public string? DestinationLocationName { get; set; }
        public int DurationDays { get; set; }
        public int DurationNights { get; set; }
        public string DurationLabel { get; set; } = string.Empty;
        public string? ShortIntro { get; set; }
        public string? OverviewDescription { get; set; }
        public string? IncludedServices { get; set; }
        public string? ExcludedServices { get; set; }
        public string? TourPolicy { get; set; }
        public decimal StandardPrice { get; set; }
        public decimal? EffectivePrice { get; set; }
        public bool IsOnSale { get; set; }
        public string? PromotionTitle { get; set; }
        public string? ThumbnailUrl { get; set; }
        public bool IsFeatured { get; set; }
        public bool IsActive { get; set; }
        public DateTime CreatedAt { get; set; }

        public List<TourItineraryDto> Itineraries { get; set; } = new List<TourItineraryDto>();
        public List<TourSpotDto> TourSpots { get; set; } = new List<TourSpotDto>();
        public List<TourIncludedServiceDto> IncludedServicesList { get; set; } = new List<TourIncludedServiceDto>();
        public List<TourDepartureDto> Departures { get; set; } = new List<TourDepartureDto>();
    }

    public class CreateUpdateTourPackageDto
    {
        [Required]
        [MaxLength(30)]
        public string TourCode { get; set; } = string.Empty;

        [Required]
        [MaxLength(255)]
        public string TourName { get; set; } = string.Empty;

        [Required]
        public int DepartureLocationId { get; set; }

        [Required]
        public int DestinationLocationId { get; set; }

        [Range(1, 30)]
        public int DurationDays { get; set; }

        [Range(0, 30)]
        public int DurationNights { get; set; }

        [Required]
        [MaxLength(30)]
        public string DurationLabel { get; set; } = string.Empty;

        [MaxLength(600)]
        public string? ShortIntro { get; set; }

        public string? OverviewDescription { get; set; }
        public string? IncludedServices { get; set; }
        public string? ExcludedServices { get; set; }
        public string? TourPolicy { get; set; }

        [Range(0, 1000000)]
        public decimal StandardPrice { get; set; }

        [MaxLength(500)]
        public string? ThumbnailUrl { get; set; }

        public bool IsFeatured { get; set; } = false;
        public bool IsActive { get; set; } = true;

        public List<TourItineraryDto>? Itineraries { get; set; }
        public List<int>? SpotIds { get; set; }
    }

    public class TourItineraryDto
    {
        public int ItineraryId { get; set; }
        public int TourId { get; set; }
        public int DayNumber { get; set; }
        public string Title { get; set; } = string.Empty;
        public string Description { get; set; } = string.Empty;
        public string? MealsIncluded { get; set; }
    }

    public class TourSpotDto
    {
        public int TourSpotId { get; set; }
        public int TourId { get; set; }
        public int SpotId { get; set; }
        public string? SpotName { get; set; }
        public string? ThumbnailUrl { get; set; }
        public int VisitDay { get; set; }
        public string? Note { get; set; }
    }

    public class TourIncludedServiceDto
    {
        public int TourServiceId { get; set; }
        public int TourId { get; set; }
        public string ServiceRole { get; set; } = "ACCOMMODATION";
        public int? ProviderId { get; set; }
        public string? ProviderName { get; set; }
        public int? VehicleId { get; set; }
        public string? VehicleName { get; set; }
        public string? Note { get; set; }
    }

    public class TourDepartureDto
    {
        public int DepartureId { get; set; }
        public int TourId { get; set; }
        public DateOnly DepartureDate { get; set; }
        public DateOnly ReturnDate { get; set; }
        public int MaxSlots { get; set; }
        public int BookedSlots { get; set; }
        public int RemainingSlots => MaxSlots - BookedSlots;
        public decimal? PriceOverride { get; set; }
        public string Status { get; set; } = "Available";
    }

    public class CreateTourDepartureDto
    {
        [Required]
        public int TourId { get; set; }

        [Required]
        public DateOnly DepartureDate { get; set; }

        [Required]
        public DateOnly ReturnDate { get; set; }

        [Range(1, 200)]
        public int MaxSlots { get; set; }

        public decimal? PriceOverride { get; set; }

        [MaxLength(50)]
        public string Status { get; set; } = "Available";
    }

    public class TourEffectivePriceDto
    {
        public int TourId { get; set; }
        public string TourCode { get; set; } = string.Empty;
        public string TourName { get; set; } = string.Empty;
        public string DepartureCity { get; set; } = string.Empty;
        public string DestinationCity { get; set; } = string.Empty;
        public string DurationLabel { get; set; } = string.Empty;
        public decimal StandardPrice { get; set; }
        public int? PromotionId { get; set; }
        public string? PromotionTitle { get; set; }
        public int? RemainingPromoSlots { get; set; }
        public decimal EffectivePrice { get; set; }
        public bool IsOnSale { get; set; }
        public DateTime? PromoEndDate { get; set; }
    }

    public class TourQueryParameters : QueryParameters
    {
        public int? DepartureLocationId { get; set; }
        public int? DestinationLocationId { get; set; }
        public int? DurationDays { get; set; }
        public decimal? MinPrice { get; set; }
        public decimal? MaxPrice { get; set; }
        public bool? IsFeatured { get; set; }
        public bool? IsOnSale { get; set; }
        public bool IncludePast { get; set; } = false;
    }
}