using System.ComponentModel.DataAnnotations;
using KarnelTravelGuide_BE.DTOs.Common;

namespace KarnelTravelGuide_BE.DTOs.Booking
{
    public class CreateBookingRequest
    {
        [Required]
        [MaxLength(100)]
        public string CustomerName { get; set; } = string.Empty;

        [Required]
        [MaxLength(20)]
        public string CustomerPhone { get; set; } = string.Empty;

        [Required]
        [EmailAddress]
        [MaxLength(100)]
        public string CustomerEmail { get; set; } = string.Empty;

        [Required]
        [MaxLength(20)]
        public string BookingType { get; set; } = "TOUR"; // 'TOUR', 'HOTEL', 'TRANSPORT', 'MIXED'

        public string? PromoCode { get; set; }

        [Required]
        [MaxLength(30)]
        public string PaymentMethod { get; set; } = "PAYPAL"; // 'PAYPAL', 'CREDIT_CARD', 'BANK_TRANSFER', 'CASH'

        [Required]
        public DateOnly ServiceStartDate { get; set; }

        [MaxLength(500)]
        public string? Notes { get; set; }

        [Required]
        [MinLength(1)]
        public List<BookingDetailRequest> Details { get; set; } = new List<BookingDetailRequest>();
    }

    public class BookingDetailRequest
    {
        [Required]
        [MaxLength(30)]
        public string ServiceCategory { get; set; } = "TOUR"; // 'TOUR', 'HOTEL_ROOM', 'TRANSPORT_TICKET'

        public int? DepartureId { get; set; }
        public int? ScheduleId { get; set; }
        public int? ServiceItemId { get; set; }

        public DateOnly? CheckInDate { get; set; }
        public DateOnly? CheckOutDate { get; set; }

        [Range(1, 100)]
        public int Quantity { get; set; } = 1;
    }

    public class BookingResponse
    {
        public int BookingId { get; set; }
        public string BookingCode { get; set; } = string.Empty;
        public int? UserId { get; set; }
        public string CustomerName { get; set; } = string.Empty;
        public string CustomerPhone { get; set; } = string.Empty;
        public string CustomerEmail { get; set; } = string.Empty;
        public string BookingType { get; set; } = string.Empty;
        public int? PromotionId { get; set; }
        public decimal SubtotalAmount { get; set; }
        public decimal DiscountAmount { get; set; }
        public decimal TotalAmount { get; set; }
        public string PaymentMethod { get; set; } = string.Empty;
        public string PaymentStatus { get; set; } = string.Empty;
        public string BookingStatus { get; set; } = string.Empty;
        public DateTime? HoldExpiresAt { get; set; }
        public double HoldSecondsRemaining => HoldExpiresAt.HasValue
            ? Math.Max(0, (HoldExpiresAt.Value - DateTime.Now).TotalSeconds)
            : 0;
        public DateOnly ServiceStartDate { get; set; }
        public bool ReminderSent { get; set; }
        public string? Notes { get; set; }
        public DateTime CreatedAt { get; set; }

        public List<BookingDetailResponse> Details { get; set; } = new List<BookingDetailResponse>();
    }

    public class BookingDetailResponse
    {
        public int DetailId { get; set; }
        public int BookingId { get; set; }
        public string ServiceCategory { get; set; } = string.Empty;
        public int? DepartureId { get; set; }
        public int? TourId { get; set; }
        public string? TourName { get; set; }
        public DateOnly? DepartureDate { get; set; }
        public DateOnly? ReturnDate { get; set; }
        public int? ScheduleId { get; set; }
        public string? RouteName { get; set; }
        public int? ServiceItemId { get; set; }
        public int? ProviderId { get; set; }
        public string? ProviderName { get; set; }
        public string? ItemName { get; set; }
        public DateOnly? CheckInDate { get; set; }
        public DateOnly? CheckOutDate { get; set; }
        public int Quantity { get; set; }
        public decimal UnitPrice { get; set; }
        public decimal LineTotal { get; set; }
    }

    public class BookingQueryParameters : QueryParameters
    {
        public string? BookingStatus { get; set; }
        public string? PaymentStatus { get; set; }
        public string? BookingType { get; set; }
        public DateOnly? ServiceStartDate { get; set; }
    }
}
