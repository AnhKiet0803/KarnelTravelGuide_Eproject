using KarnelTravelGuide_BE.DTOs.Promotion;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Services
{
    public interface IPromotionService
    {
        Task<ApiResult<List<PromotionDto>>> GetAllAsync();
        Task<ApiResult<PromotionDto>> GetByIdAsync(int id);
        Task<ApiResult<PromotionDto>> CreateAsync(CreateUpdatePromotionDto dto);
        Task<ApiResult<PromotionDto>> UpdateAsync(int id, CreateUpdatePromotionDto dto);
        Task<ApiResult<bool>> DeleteAsync(int id);
        Task<ApiResult<CheckPromoResponse>> CheckPromoAsync(CheckPromoRequest request);
    }
}
