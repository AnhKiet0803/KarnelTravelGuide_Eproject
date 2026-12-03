using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace KarnelTravelGuide_BE.Entities
{
    [Table("ServiceItems")]
    public class ServiceItem
    {
        [Key]
        [Column("item_id")]
        public int ItemId { get; set; }

        [Column("provider_id")]
        public int ProviderId { get; set; }

        [Required]
        [MaxLength(150)]
        [Column("item_name")]
        public string ItemName { get; set; } = string.Empty;

        [MaxLength(500)]
        [Column("description")]
        public string? Description { get; set; }

        [Column("capacity")]
        public int Capacity { get; set; } = 2;

        [Column("base_price", TypeName = "decimal(10, 2)")]
        public decimal BasePrice { get; set; }

        [Column("total_quantity")]
        public int TotalQuantity { get; set; } = 1;

        [MaxLength(500)]
        [Column("image_url")]
        public string? ImageUrl { get; set; }

        [Column("is_active")]
        public bool IsActive { get; set; } = true;

        // Navigations
        public virtual ServiceProvider? Provider { get; set; }
    }
}
