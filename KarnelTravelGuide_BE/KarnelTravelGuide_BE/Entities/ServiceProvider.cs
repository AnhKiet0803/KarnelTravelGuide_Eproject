using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace KarnelTravelGuide_BE.Entities
{
    [Table("ServiceProviders")]
    public class ServiceProvider
    {
        [Key]
        [Column("provider_id")]
        public int ProviderId { get; set; }

        [Column("location_id")]
        public int LocationId { get; set; }

        [Required]
        [MaxLength(20)]
        [Column("service_type")]
        public string ServiceType { get; set; } = "Hotel"; // 'Hotel', 'Resort', 'Restaurant'

        [Required]
        [MaxLength(200)]
        [Column("provider_name")]
        public string ProviderName { get; set; } = string.Empty;

        [Column("star_rating")]
        public int? StarRating { get; set; }

        [Required]
        [MaxLength(255)]
        [Column("address")]
        public string Address { get; set; } = string.Empty;

        [MaxLength(20)]
        [Column("phone")]
        public string? Phone { get; set; }

        [MaxLength(255)]
        [Column("website")]
        public string? Website { get; set; }

        [Column("min_price", TypeName = "decimal(10, 2)")]
        public decimal? MinPrice { get; set; }

        [Column("max_price", TypeName = "decimal(10, 2)")]
        public decimal? MaxPrice { get; set; }

        [MaxLength(500)]
        [Column("short_intro")]
        public string? ShortIntro { get; set; }

        [Column("detailed_description")]
        public string? DetailedDescription { get; set; }

        [Column("amenities")]
        public string? Amenities { get; set; }

        [MaxLength(500)]
        [Column("check_in_out_policy")]
        public string? CheckInOutPolicy { get; set; }

        [MaxLength(500)]
        [Column("thumbnail_url")]
        public string? ThumbnailUrl { get; set; }

        [Column("is_active")]
        public bool IsActive { get; set; } = true;

        [Column("created_at")]
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

        // Navigations
        public virtual Location? Location { get; set; }
        public virtual ICollection<ServiceItem> ServiceItems { get; set; } = new List<ServiceItem>();
    }
}
