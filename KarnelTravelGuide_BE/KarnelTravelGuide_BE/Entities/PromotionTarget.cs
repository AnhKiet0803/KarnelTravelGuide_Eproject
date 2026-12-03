using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace KarnelTravelGuide_BE.Entities
{
    [Table("PromotionTargets")]
    public class PromotionTarget
    {
        [Key]
        [Column("target_id")]
        public int TargetId { get; set; }

        [Column("promotion_id")]
        public int PromotionId { get; set; }

        [Required]
        [MaxLength(20)]
        [Column("target_type")]
        public string TargetType { get; set; } = "ALL"; // 'TOUR', 'PROVIDER', 'SCHEDULE', 'ALL'

        [Column("target_entity_id")]
        public int? TargetEntityId { get; set; }

        // Navigations
        public virtual Promotion? Promotion { get; set; }
    }
}
