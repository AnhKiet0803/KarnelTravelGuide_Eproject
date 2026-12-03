using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace KarnelTravelGuide_BE.Entities
{
    [Table("Promotions")]
    public class Promotion
    {
        [Key]
        [Column("promotion_id")]
        public int PromotionId { get; set; }

        [MaxLength(50)]
        [Column("promo_code")]
        public string? PromoCode { get; set; }

        [Required]
        [MaxLength(200)]
        [Column("title")]
        public string Title { get; set; } = string.Empty;

        [Column("description")]
        public string? Description { get; set; }

        [Required]
        [MaxLength(20)]
        [Column("discount_type")]
        public string DiscountType { get; set; } = "PERCENT"; // 'PERCENT' or 'FIXED_AMOUNT'

        [Column("discount_value", TypeName = "decimal(10, 2)")]
        public decimal DiscountValue { get; set; }

        [Column("start_date")]
        public DateTime StartDate { get; set; }

        [Column("end_date")]
        public DateTime EndDate { get; set; }

        [Column("max_usage_slots")]
        public int? MaxUsageSlots { get; set; }

        [Column("used_slots")]
        public int UsedSlots { get; set; } = 0;

        [Column("is_active")]
        public bool IsActive { get; set; } = true;

        // Navigations
        public virtual ICollection<PromotionTarget> Targets { get; set; } = new List<PromotionTarget>();
        public virtual ICollection<Booking> Bookings { get; set; } = new List<Booking>();
    }
}
