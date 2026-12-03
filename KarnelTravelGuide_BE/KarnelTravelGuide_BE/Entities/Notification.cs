using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace KarnelTravelGuide_BE.Entities
{
    [Table("Notifications")]
    public class Notification
    {
        [Key]
        [Column("notification_id")]
        public int NotificationId { get; set; }

        [Column("user_id")]
        public int UserId { get; set; }

        [Required]
        [MaxLength(200)]
        [Column("title")]
        public string Title { get; set; } = string.Empty;

        [Required]
        [Column("message")]
        public string Message { get; set; } = string.Empty;

        [Required]
        [MaxLength(50)]
        [Column("notification_type")]
        public string NotificationType { get; set; } = "BOOKING"; // 'BOOKING', 'PAYMENT_SUCCESS', 'DEPARTURE_REMINDER', 'PROMOTION', 'SYSTEM'

        [MaxLength(50)]
        [Column("reference_id")]
        public string? ReferenceId { get; set; }

        [Column("is_read")]
        public bool IsRead { get; set; } = false;

        [Column("created_at")]
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

        // Navigations
        public virtual User? User { get; set; }
    }
}
