using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace KarnelTravelGuide_BE.Entities
{
    [Table("Locations")]
    public class Location
    {
        [Key]
        [Column("location_id")]
        public int LocationId { get; set; }

        [Required]
        [MaxLength(100)]
        [Column("location_name")]
        public string LocationName { get; set; } = string.Empty;

        [Required]
        [MaxLength(50)]
        [Column("region")]
        public string Region { get; set; } = string.Empty; // 'North', 'Central', 'South'

        [MaxLength(500)]
        [Column("thumbnail_url")]
        public string? ThumbnailUrl { get; set; }

        [Column("description")]
        public string? Description { get; set; }

        // Navigations
        public virtual ICollection<TouristSpot> TouristSpots { get; set; } = new List<TouristSpot>();
        public virtual ICollection<ServiceProvider> ServiceProviders { get; set; } = new List<ServiceProvider>();
    }
}