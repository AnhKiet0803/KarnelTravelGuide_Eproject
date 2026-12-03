using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace KarnelTravelGuide_BE.Entities
{
    [Table("TouristSpots")]
    public class TouristSpot
    {
        [Key]
        [Column("spot_id")]
        public int SpotId { get; set; }

        [Column("location_id")]
        public int LocationId { get; set; }

        [Column("category_id")]
        public int CategoryId { get; set; }

        [Required]
        [MaxLength(200)]
        [Column("spot_name")]
        public string SpotName { get; set; } = string.Empty;

        [MaxLength(500)]
        [Column("thumbnail_url")]
        public string? ThumbnailUrl { get; set; }

        [MaxLength(500)]
        [Column("short_summary")]
        public string? ShortSummary { get; set; }

        [Column("detailed_article")]
        public string? DetailedArticle { get; set; }

        [MaxLength(100)]
        [Column("opening_hours")]
        public string? OpeningHours { get; set; }

        [MaxLength(150)]
        [Column("ticket_price_info")]
        public string? TicketPriceInfo { get; set; }

        [MaxLength(255)]
        [Column("address_detail")]
        public string? AddressDetail { get; set; }

        [Column("is_featured")]
        public bool IsFeatured { get; set; } = false;

        [Column("created_at")]
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

        // Navigations
        public virtual Location? Location { get; set; }
        public virtual CategoryType? Category { get; set; }
        public virtual ICollection<TourSpot> TourSpots { get; set; } = new List<TourSpot>();
    }
}
