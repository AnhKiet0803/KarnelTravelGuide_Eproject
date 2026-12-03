using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace KarnelTravelGuide_BE.Entities
{
    [Table("MediaGalleries")]
    public class MediaGallery
    {
        [Key]
        [Column("media_id")]
        public int MediaId { get; set; }

        [Required]
        [MaxLength(30)]
        [Column("entity_type")]
        public string EntityType { get; set; } = string.Empty; // 'SPOT', 'TOUR', 'PROVIDER', 'VEHICLE'

        [Column("entity_id")]
        public int EntityId { get; set; }

        [Required]
        [MaxLength(500)]
        [Column("image_url")]
        public string ImageUrl { get; set; } = string.Empty;

        [MaxLength(255)]
        [Column("caption")]
        public string? Caption { get; set; }

        [Column("sort_order")]
        public int SortOrder { get; set; } = 0;
    }
}
