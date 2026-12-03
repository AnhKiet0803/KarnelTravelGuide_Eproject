using System.ComponentModel.DataAnnotations;

namespace KarnelTravelGuide_BE.DTOs.Payment
{
    public class PaymentDto
    {
        public int PaymentId { get; set; }
        public int BookingId { get; set; }
        public string? BookingCode { get; set; }
        public string PaymentMethod { get; set; } = string.Empty;
        public string? TransactionCode { get; set; }
        public decimal Amount { get; set; }
        public string Currency { get; set; } = "USD";
        public string PaymentStatus { get; set; } = string.Empty;
        public DateTime ExpiredAt { get; set; }
        public DateTime? PaidAt { get; set; }
        public DateTime CreatedAt { get; set; }
    }

    public class CreatePaypalOrderReq
    {
        [Required]
        public string BookingCode { get; set; } = string.Empty;
    }

    public class PaypalOrderResponse
    {
        public string PaypalOrderId { get; set; } = string.Empty;
        public string Status { get; set; } = string.Empty;
        public string? ApprovalUrl { get; set; }
        public decimal AmountUsd { get; set; }
        public string BookingCode { get; set; } = string.Empty;
    }

    public class CapturePaypalOrderReq
    {
        [Required]
        public string BookingCode { get; set; } = string.Empty;
    }
}
