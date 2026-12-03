using KarnelTravelGuide_BE.Entities;

namespace KarnelTravelGuide_BE.Repositories
{
    public interface IPaymentRepository : IBaseRepository<Payment>
    {
        Task<Payment?> GetByTransactionCodeAsync(string transactionCode);
        Task<List<Payment>> GetByBookingIdAsync(int bookingId);
    }
}
