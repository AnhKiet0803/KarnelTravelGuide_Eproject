using KarnelTravelGuide_BE.DTOs.TouristSpot;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Repositories
{
    public interface ITouristSpotRepository : IBaseRepository<TouristSpot>
    {
        Task<PagedResult<TouristSpot>> GetSpotsPagedAsync(TouristSpotQueryParameters parameters);
        Task<List<TouristSpot>> GetFeaturedSpotsAsync();
        Task<TouristSpot?> GetSpotWithDetailsAsync(int spotId);
    }
}
