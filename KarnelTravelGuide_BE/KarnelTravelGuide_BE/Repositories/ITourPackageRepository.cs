using KarnelTravelGuide_BE.DTOs.Tour;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Repositories
{
    public interface ITourPackageRepository : IBaseRepository<TourPackage>
    {
        Task<PagedResult<TourPackage>> GetToursPagedAsync(TourQueryParameters parameters);
        Task<TourPackage?> GetTourDetailAsync(int tourId);
        Task<TourPackage?> GetTourByCodeAsync(string tourCode);
        Task<List<TourEffectivePrice>> GetEffectivePricesAsync();
        Task<TourEffectivePrice?> GetEffectivePriceByTourIdAsync(int tourId);

        // Departures
        Task<List<TourDeparture>> GetDeparturesByTourIdAsync(int tourId);
        Task<TourDeparture?> GetDepartureByIdAsync(int departureId);
        Task AddDepartureAsync(TourDeparture departure);
        void UpdateDeparture(TourDeparture departure);
    }
}
