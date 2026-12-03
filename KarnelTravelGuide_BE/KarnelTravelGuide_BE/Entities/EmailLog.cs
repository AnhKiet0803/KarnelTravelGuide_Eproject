using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace KarnelTravelGuide_BE.Entities
{
    [Table("EmailLogs")]
    public class EmailLog
    {
        [Key]
        [Column("email_log_id")]
        public int EmailLogId { get; set; }

        [Column("booking_id")]
        public int? BookingId { get; set; }

        [Column("user_id")]
        public int? UserId { get; set; }

        [Required]
        [MaxLength(40)]
        [Column("email_type")]
        public string EmailType { get; set; } = "GENERAL"; // 'PAYMENT_SUCCESS', 'DEPARTURE_REMINDER', 'BOOKING_EXPIRED', 'GENERAL'

        [Required]
        [MaxLength(100)]
        [EmailAddress]
        [Column("recipient_email")]
        public string RecipientEmail { get; set; } = string.Empty;

        [Required]
        [MaxLength(255)]
        [Column("subject")]
        public string Subject { get; set; } = string.Empty;

        [Required]
        [Column("body_content")]
        public string BodyContent { get; set; } = string.Empty;

        [Required]
        [MaxLength(30)]
        [Column("send_status")]
        public string SendStatus { get; set; } = "PENDING"; // 'PENDING', 'SENT', 'FAILED'

        [Column("error_message")]
        public string? ErrorMessage { get; set; }

        [Column("sent_at")]
        public DateTime? SentAt { get; set; }

        [Column("created_at")]
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

        // Navigations
        public virtual Booking? Booking { get; set; }
        public virtual User? User { get; set; }
    }
}
