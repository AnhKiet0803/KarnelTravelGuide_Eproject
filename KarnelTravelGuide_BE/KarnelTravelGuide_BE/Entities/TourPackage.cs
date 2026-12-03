using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace KarnelTravelGuide_BE.Entities
{
    [Table("TourPackages")]
    public class TourPackage
    {
        [Key]
        [Column("tour_id")]
        public int TourId { get; set; }

        [Required]
        [MaxLength(30)]
        [Column("tour_code")]
        public string TourCode { get; set; } = string.Empty;

        [Required]
        [MaxLength(255)]
        [Column("tour_name")]
        public string TourName { get; set; } = string.Empty;

        [Column("departure_location_id")]
        public int DepartureLocationId { get; set; }

        [Column("destination_location_id")]
        public int DestinationLocationId { get; set; }

        [Column("duration_days")]
        public int DurationDays { get; set; }

        [Column("duration_nights")]
        public int DurationNights { get; set; }

        [Required]
        [MaxLength(30)]
        [Column("duration_label")]
        public string DurationLabel { get; set; } = string.Empty; // e.g., '2N1Đ', '3N2Đ'

        [MaxLength(600)]
        [Column("short_intro")]
        public string? ShortIntro { get; set; }

        [Column("overview_description")]
        public string? OverviewDescription { get; set; }

        [Column("included_services")]
        public string? IncludedServices { get; set; }

        [Column("excluded_services")]
        public string? ExcludedServices { get; set; }

        [Column("tour_policy")]
        public string? TourPolicy { get; set; }

        [Column("standard_price", TypeName = "decimal(10, 2)")]
        public decimal StandardPrice { get; set; }

        [MaxLength(500)]
        [Column("thumbnail_url")]
        public string? ThumbnailUrl { get; set; }

        [Column("is_featured")]
        public bool IsFeatured { get; set; } = false;

        [Column("is_active")]
        public bool IsActive { get; set; } = true;

        [Column("created_at")]
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

        // Navigations
        public virtual Location? DepartureLocation { get; set; }
        public virtual Location? DestinationLocation { get; set; }
        public virtual ICollection<TourItinerary> Itineraries { get; set; } = new List<TourItinerary>();
        public virtual ICollection<TourSpot> TourSpots { get; set; } = new List<TourSpot>();
        public virtual ICollection<TourIncludedService> IncludedServicesList { get; set; } = new List<TourIncludedService>();
        public virtual ICollection<TourDeparture> Departures { get; set; } = new List<TourDeparture>();
    }
}
