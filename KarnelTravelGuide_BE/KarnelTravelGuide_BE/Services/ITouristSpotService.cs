using KarnelTravelGuide_BE.DTOs.TouristSpot;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Services
{
    public interface ITouristSpotService
    {
        Task<ApiResult<PagedResult<TouristSpotDto>>> GetSpotsPagedAsync(TouristSpotQueryParameters parameters);
        Task<ApiResult<List<TouristSpotDto>>> GetFeaturedSpotsAsync();
        Task<ApiResult<TouristSpotDto>> GetByIdAsync(int id);
        Task<ApiResult<TouristSpotDto>> CreateAsync(CreateUpdateTouristSpotDto dto);
        Task<ApiResult<TouristSpotDto>> UpdateAsync(int id, CreateUpdateTouristSpotDto dto);
        Task<ApiResult<bool>> DeleteAsync(int id);
    }
}
