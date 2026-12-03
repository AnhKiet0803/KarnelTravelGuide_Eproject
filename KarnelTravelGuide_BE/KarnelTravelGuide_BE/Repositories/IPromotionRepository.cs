using KarnelTravelGuide_BE.Entities;

namespace KarnelTravelGuide_BE.Repositories
{
    public interface IPromotionRepository : IBaseRepository<Promotion>
    {
        Task<Promotion?> GetByPromoCodeAsync(string promoCode);
        Task<Promotion?> GetPromotionWithTargetsAsync(int promotionId);
        Task<List<Promotion>> GetActivePromotionsAsync();
    }
}
