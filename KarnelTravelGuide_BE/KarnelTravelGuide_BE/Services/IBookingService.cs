using KarnelTravelGuide_BE.DTOs.Booking;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Services
{
    public interface IBookingService
    {
        Task<ApiResult<BookingResponse>> CreateBookingAsync(CreateBookingRequest request, int? userId = null);
        Task<ApiResult<BookingResponse>> GetBookingByCodeAsync(string bookingCode, int? userId = null, bool isAdmin = false);
        Task<ApiResult<PagedResult<BookingResponse>>> GetUserBookingsAsync(int userId, BookingQueryParameters parameters);
        Task<ApiResult<PagedResult<BookingResponse>>> GetAllBookingsAsync(BookingQueryParameters parameters);
        Task<ApiResult<bool>> CancelBookingAsync(string bookingCode, int? userId = null, bool isAdmin = false);
        Task<ApiResult<int>> ReleaseExpiredBookingsAsync();
    }
}
