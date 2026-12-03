using KarnelTravelGuide_BE.DTOs.ServiceProvider;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Models;
using ServiceProvider = KarnelTravelGuide_BE.Entities.ServiceProvider;

namespace KarnelTravelGuide_BE.Repositories
{
    public interface IServiceProviderRepository : IBaseRepository<ServiceProvider>
    {
        Task<PagedResult<ServiceProvider>> GetProvidersPagedAsync(ServiceProviderQueryParameters parameters);
        Task<ServiceProvider?> GetProviderWithDetailsAsync(int providerId);
        Task<List<RoomAvailabilityDto>> GetAvailableRoomsAsync(int providerId, DateOnly checkIn, DateOnly checkOut);
    }
}
