using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.Entities;

namespace KarnelTravelGuide_BE.Repositories.Impl
{
    public class PromotionRepository : BaseRepository<Promotion>, IPromotionRepository
    {
        public PromotionRepository(KarnelTravelGuideDbContext context) : base(context)
        {
        }

        public async Task<Promotion?> GetByPromoCodeAsync(string promoCode)
        {
            var normalized = promoCode.Trim().ToUpper();
            var now = DateTime.UtcNow;
            return await DbSet
                .Include(p => p.Targets)
                .FirstOrDefaultAsync(p => p.PromoCode != null &&
                                          p.PromoCode.ToUpper() == normalized &&
                                          p.IsActive &&
                                          p.StartDate <= now &&
                                          p.EndDate >= now &&
                                          (!p.MaxUsageSlots.HasValue || p.UsedSlots < p.MaxUsageSlots.Value));
        }

        public async Task<Promotion?> GetPromotionWithTargetsAsync(int promotionId)
        {
            return await DbSet
                .Include(p => p.Targets)
                .FirstOrDefaultAsync(p => p.PromotionId == promotionId);
        }

        public async Task<List<Promotion>> GetActivePromotionsAsync()
        {
            var now = DateTime.UtcNow;
            return await DbSet
                .Include(p => p.Targets)
                .Where(p => p.IsActive && p.StartDate <= now && p.EndDate >= now)
                .AsNoTracking()
                .ToListAsync();
        }
    }
}
