using KarnelTravelGuide_BE.DTOs.Booking;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Repositories
{
    public interface IBookingRepository : IBaseRepository<Booking>
    {
        Task<Booking?> GetByBookingCodeAsync(string bookingCode);
        Task<PagedResult<Booking>> GetBookingsPagedAsync(BookingQueryParameters parameters, int? userId = null);
        Task<int> ReleaseExpiredBookingsAsync();
        Task<bool> ConfirmPaymentSuccessAsync(string bookingCode, string transactionCode, string? gatewayResponse = null);
        Task<List<Booking>> GetBookingsNeedingDepartureReminderAsync(DateOnly tomorrow);
    }
}
