using KarnelTravelGuide_BE.DTOs.Transport;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Services
{
    public interface ITransportService
    {
        // Routes
        Task<ApiResult<List<TransportRouteDto>>> GetAllRoutesAsync();
        Task<ApiResult<TransportRouteDto>> GetRouteByIdAsync(int id);
        Task<ApiResult<TransportRouteDto>> CreateRouteAsync(CreateUpdateTransportRouteDto dto);
        Task<ApiResult<TransportRouteDto>> UpdateRouteAsync(int id, CreateUpdateTransportRouteDto dto);
        Task<ApiResult<bool>> DeleteRouteAsync(int id);

        // Schedules
        Task<ApiResult<PagedResult<ScheduleDto>>> GetSchedulesPagedAsync(ScheduleQueryParameters parameters);
        Task<ApiResult<ScheduleDto>> GetScheduleByIdAsync(int id);
        Task<ApiResult<ScheduleDto>> CreateScheduleAsync(CreateUpdateScheduleDto dto);
        Task<ApiResult<ScheduleDto>> UpdateScheduleAsync(int id, CreateUpdateScheduleDto dto);
        Task<ApiResult<bool>> DeleteScheduleAsync(int id);
    }
}
