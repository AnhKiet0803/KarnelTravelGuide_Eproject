using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.Entities;

namespace KarnelTravelGuide_BE.Repositories.Impl
{
    public class PaymentRepository : BaseRepository<Payment>, IPaymentRepository
    {
        public PaymentRepository(KarnelTravelGuideDbContext context) : base(context)
        {
        }

        public async Task<Payment?> GetByTransactionCodeAsync(string transactionCode)
        {
            return await DbSet
                .Include(p => p.Booking)
                .FirstOrDefaultAsync(p => p.TransactionCode == transactionCode);
        }

        public async Task<List<Payment>> GetByBookingIdAsync(int bookingId)
        {
            return await DbSet
                .Where(p => p.BookingId == bookingId)
                .OrderByDescending(p => p.CreatedAt)
                .ToListAsync();
        }
    }
}
