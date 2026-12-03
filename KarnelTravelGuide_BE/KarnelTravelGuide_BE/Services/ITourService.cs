using KarnelTravelGuide_BE.DTOs.Tour;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Services
{
    public interface ITourService
    {
        Task<ApiResult<PagedResult<TourPackageDto>>> GetToursPagedAsync(TourQueryParameters parameters);
        Task<ApiResult<TourPackageDto>> GetTourDetailAsync(int tourId);
        Task<ApiResult<TourPackageDto>> GetTourByCodeAsync(string tourCode);
        Task<ApiResult<TourPackageDto>> CreateTourAsync(CreateUpdateTourPackageDto dto);
        Task<ApiResult<TourPackageDto>> UpdateTourAsync(int tourId, CreateUpdateTourPackageDto dto);
        Task<ApiResult<bool>> DeleteTourAsync(int tourId);

        // Departures
        Task<ApiResult<List<TourDepartureDto>>> GetDeparturesAsync(int tourId);
        Task<ApiResult<TourDepartureDto>> AddDepartureAsync(CreateTourDepartureDto dto);
        Task<ApiResult<TourDepartureDto>> UpdateDepartureAsync(int departureId, CreateTourDepartureDto dto);

        // Effective Prices View
        Task<ApiResult<List<TourEffectivePriceDto>>> GetEffectivePricesAsync();
    }
}
