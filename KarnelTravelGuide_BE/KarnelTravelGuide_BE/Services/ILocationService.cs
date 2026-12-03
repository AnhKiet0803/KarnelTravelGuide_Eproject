using KarnelTravelGuide_BE.DTOs.Location;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Services
{
    public interface ILocationService
    {
        Task<ApiResult<List<LocationDto>>> GetAllAsync();
        Task<ApiResult<LocationDto>> GetByIdAsync(int id);
        Task<ApiResult<LocationDto>> CreateAsync(CreateUpdateLocationDto dto);
        Task<ApiResult<LocationDto>> UpdateAsync(int id, CreateUpdateLocationDto dto);
        Task<ApiResult<bool>> DeleteAsync(int id);
    }
}
