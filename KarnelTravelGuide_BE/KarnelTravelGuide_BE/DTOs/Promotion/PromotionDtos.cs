using System.ComponentModel.DataAnnotations;

namespace KarnelTravelGuide_BE.DTOs.Promotion
{
    public class PromotionDto
    {
        public int PromotionId { get; set; }
        public string? PromoCode { get; set; }
        public string Title { get; set; } = string.Empty;
        public string? Description { get; set; }
        public string DiscountType { get; set; } = "PERCENT";
        public decimal DiscountValue { get; set; }
        public DateTime StartDate { get; set; }
        public DateTime EndDate { get; set; }
        public int? MaxUsageSlots { get; set; }
        public int UsedSlots { get; set; }
        public int? RemainingSlots => MaxUsageSlots.HasValue ? (MaxUsageSlots.Value - UsedSlots) : null;
        public bool IsActive { get; set; }
        public List<PromotionTargetDto> Targets { get; set; } = new List<PromotionTargetDto>();
    }

    public class PromotionTargetDto
    {
        public int TargetId { get; set; }
        public int PromotionId { get; set; }
        public string TargetType { get; set; } = "ALL";
        public int? TargetEntityId { get; set; }
    }

    public class CreateUpdatePromotionDto
    {
        [MaxLength(50)]
        public string? PromoCode { get; set; }

        [Required]
        [MaxLength(200)]
        public string Title { get; set; } = string.Empty;

        public string? Description { get; set; }

        [Required]
        [MaxLength(20)]
        public string DiscountType { get; set; } = "PERCENT"; // 'PERCENT', 'FIXED_AMOUNT'

        [Range(0.01, 1000000)]
        public decimal DiscountValue { get; set; }

        [Required]
        public DateTime StartDate { get; set; }

        [Required]
        public DateTime EndDate { get; set; }

        public int? MaxUsageSlots { get; set; }

        public bool IsActive { get; set; } = true;

        public List<PromotionTargetDto>? Targets { get; set; }
    }

    public class CheckPromoRequest
    {
        [Required]
        public string PromoCode { get; set; } = string.Empty;

        [Required]
        public string TargetType { get; set; } = "ALL"; // 'TOUR', 'PROVIDER', 'SCHEDULE', 'ALL'

        public int? TargetEntityId { get; set; }

        [Range(0, 1000000)]
        public decimal OrderAmount { get; set; }
    }

    public class CheckPromoResponse
    {
        public bool IsValid { get; set; }
        public string? Message { get; set; }
        public int? PromotionId { get; set; }
        public string? PromoCode { get; set; }
        public string? Title { get; set; }
        public string? DiscountType { get; set; }
        public decimal DiscountValue { get; set; }
        public decimal DiscountAmount { get; set; }
        public decimal FinalAmount { get; set; }
    }
}
