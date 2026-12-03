using KarnelTravelGuide_BE.DTOs.Vehicle;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Services
{
    public interface IVehicleService
    {
        Task<ApiResult<List<VehicleDto>>> GetAllAsync();
        Task<ApiResult<VehicleDto>> GetByIdAsync(int id);
        Task<ApiResult<VehicleDto>> CreateAsync(CreateUpdateVehicleDto dto);
        Task<ApiResult<VehicleDto>> UpdateAsync(int id, CreateUpdateVehicleDto dto);
        Task<ApiResult<bool>> DeleteAsync(int id);
    }
}
