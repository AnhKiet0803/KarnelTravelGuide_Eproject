using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace KarnelTravelGuide_BE.Entities
{
    [Table("Bookings")]
    public class Booking
    {
        [Key]
        [Column("booking_id")]
        public int BookingId { get; set; }

        [Required]
        [MaxLength(30)]
        [Column("booking_code")]
        public string BookingCode { get; set; } = string.Empty;

        [Column("user_id")]
        public int? UserId { get; set; }

        [Required]
        [MaxLength(100)]
        [Column("customer_name")]
        public string CustomerName { get; set; } = string.Empty;

        [Required]
        [MaxLength(20)]
        [Column("customer_phone")]
        public string CustomerPhone { get; set; } = string.Empty;

        [Required]
        [MaxLength(100)]
        [EmailAddress]
        [Column("customer_email")]
        public string CustomerEmail { get; set; } = string.Empty;

        [Required]
        [MaxLength(20)]
        [Column("booking_type")]
        public string BookingType { get; set; } = "TOUR"; // 'TOUR', 'HOTEL', 'TRANSPORT', 'MIXED'

        [Column("promotion_id")]
        public int? PromotionId { get; set; }

        [Column("subtotal_amount", TypeName = "decimal(10, 2)")]
        public decimal SubtotalAmount { get; set; }

        [Column("discount_amount", TypeName = "decimal(10, 2)")]
        public decimal DiscountAmount { get; set; } = 0;

        [Column("total_amount", TypeName = "decimal(10, 2)")]
        public decimal TotalAmount { get; set; }

        [Required]
        [MaxLength(30)]
        [Column("payment_method")]
        public string PaymentMethod { get; set; } = "PAYPAL"; // 'PAYPAL', 'CREDIT_CARD', 'BANK_TRANSFER', 'CASH'

        [Required]
        [MaxLength(50)]
        [Column("payment_status")]
        public string PaymentStatus { get; set; } = "Pending Payment"; // 'Pending Payment', 'Paid', 'Payment Expired', 'Refunded'

        [Required]
        [MaxLength(50)]
        [Column("booking_status")]
        public string BookingStatus { get; set; } = "Temporary Hold"; // 'Temporary Hold', 'Pending Approval', 'Confirmed', 'Completed', 'Cancelled'

        [Column("hold_expires_at")]
        public DateTime? HoldExpiresAt { get; set; }

        [Column("service_start_date")]
        public DateOnly ServiceStartDate { get; set; }

        [Column("reminder_sent")]
        public bool ReminderSent { get; set; } = false;

        [MaxLength(500)]
        [Column("notes")]
        public string? Notes { get; set; }

        [Column("created_at")]
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

        // Navigations
        public virtual User? User { get; set; }
        public virtual Promotion? Promotion { get; set; }
        public virtual ICollection<BookingDetail> BookingDetails { get; set; } = new List<BookingDetail>();
        public virtual ICollection<Payment> Payments { get; set; } = new List<Payment>();
        public virtual ICollection<EmailLog> EmailLogs { get; set; } = new List<EmailLog>();
    }
}