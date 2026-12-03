using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace KarnelTravelGuide_BE.Entities
{
    [Table("UserExperienceViews")]
    public class UserExperienceView
    {
        [Key]
        [Column("view_id")]
        public long ViewId { get; set; }

        [Column("user_id")]
        public int UserId { get; set; }

        [Required]
        [MaxLength(20)]
        [Column("item_type")]
        public string ItemType { get; set; } = "TOUR"; // 'TOUR', 'PROVIDER', 'SPOT'

        [Column("item_id")]
        public int ItemId { get; set; }

        [Column("viewed_at")]
        public DateTime ViewedAt { get; set; } = DateTime.Now;
    }
}
