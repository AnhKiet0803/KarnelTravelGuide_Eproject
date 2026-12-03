using KarnelTravelGuide_BE.DTOs.ServiceProvider;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Services
{
    public interface IServiceProviderService
    {
        Task<ApiResult<PagedResult<ServiceProviderDto>>> GetProvidersPagedAsync(ServiceProviderQueryParameters parameters);
        Task<ApiResult<ServiceProviderDto>> GetByIdAsync(int id);
        Task<ApiResult<ServiceProviderDto>> CreateAsync(CreateUpdateServiceProviderDto dto);
        Task<ApiResult<ServiceProviderDto>> UpdateAsync(int id, CreateUpdateServiceProviderDto dto);
        Task<ApiResult<bool>> DeleteAsync(int id);
        Task<ApiResult<List<RoomAvailabilityDto>>> GetAvailableRoomsAsync(int providerId, DateOnly checkIn, DateOnly checkOut);

        // ServiceItem
        Task<ApiResult<ServiceItemDto>> AddServiceItemAsync(CreateUpdateServiceItemDto dto);
        Task<ApiResult<ServiceItemDto>> UpdateServiceItemAsync(int itemId, CreateUpdateServiceItemDto dto);
        Task<ApiResult<bool>> DeleteServiceItemAsync(int itemId);
    }
}
