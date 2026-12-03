using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace KarnelTravelGuide_BE.Entities
{
    [Table("Payments")]
    public class Payment
    {
        [Key]
        [Column("payment_id")]
        public int PaymentId { get; set; }

        [Column("booking_id")]
        public int BookingId { get; set; }

        [Required]
        [MaxLength(30)]
        [Column("payment_method")]
        public string PaymentMethod { get; set; } = "PAYPAL"; // 'PAYPAL', 'CREDIT_CARD', 'BANK_TRANSFER', 'CASH'

        [MaxLength(100)]
        [Column("transaction_code")]
        public string? TransactionCode { get; set; } // PayPal Order ID / Capture ID

        [Column("amount", TypeName = "decimal(10, 2)")]
        public decimal Amount { get; set; }

        [Required]
        [MaxLength(10)]
        [Column("currency")]
        public string Currency { get; set; } = "USD";

        [Required]
        [MaxLength(30)]
        [Column("payment_status")]
        public string PaymentStatus { get; set; } = "PENDING"; // 'PENDING', 'SUCCESS', 'FAILED', 'EXPIRED', 'REFUNDED'

        [Column("expired_at")]
        public DateTime ExpiredAt { get; set; }

        [Column("paid_at")]
        public DateTime? PaidAt { get; set; }

        [Column("gateway_response")]
        public string? GatewayResponse { get; set; }

        [Column("created_at")]
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

        // Navigations
        public virtual Booking? Booking { get; set; }
    }
}
