using KarnelTravelGuide_BE.DTOs.Payment;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Services
{
    public interface IPaypalService
    {
        Task<ApiResult<PaypalOrderResponse>> CreateOrderAsync(string bookingCode);
        Task<ApiResult<PaymentDto>> CaptureOrderAsync(string paypalOrderId, string bookingCode);
    }
}
