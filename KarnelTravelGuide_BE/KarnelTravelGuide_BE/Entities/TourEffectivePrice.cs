using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using Microsoft.EntityFrameworkCore;

namespace KarnelTravelGuide_BE.Entities
{
    [Keyless]
    [Table("vw_TourEffectivePrices")]
    public class TourEffectivePrice
    {
        [Column("tour_id")]
        public int TourId { get; set; }

        [Column("tour_code")]
        public string TourCode { get; set; } = string.Empty;

        [Column("tour_name")]
        public string TourName { get; set; } = string.Empty;

        [Column("departure_city")]
        public string DepartureCity { get; set; } = string.Empty;

        [Column("destination_city")]
        public string DestinationCity { get; set; } = string.Empty;

        [Column("duration_label")]
        public string DurationLabel { get; set; } = string.Empty;

        [Column("standard_price", TypeName = "decimal(10, 2)")]
        public decimal StandardPrice { get; set; }

        [Column("promotion_id")]
        public int? PromotionId { get; set; }

        [Column("promotion_title")]
        public string? PromotionTitle { get; set; }

        [Column("max_usage_slots")]
        public int? MaxUsageSlots { get; set; }

        [Column("used_slots")]
        public int? UsedSlots { get; set; }

        [Column("remaining_promo_slots")]
        public int? RemainingPromoSlots { get; set; }

        [Column("effective_price", TypeName = "decimal(10, 2)")]
        public decimal EffectivePrice { get; set; }

        [Column("is_on_sale")]
        public int IsOnSaleInt { get; set; }

        public bool IsOnSale => IsOnSaleInt == 1;

        [Column("promo_end_date")]
        public DateTime? PromoEndDate { get; set; }
    }
}
