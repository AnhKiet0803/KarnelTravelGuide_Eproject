using KarnelTravelGuide_BE.DTOs.Transport;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Repositories
{
    public interface ITransportRepository
    {
        // Routes
        Task<List<TransportRoute>> GetAllRoutesAsync();
        Task<TransportRoute?> GetRouteByIdAsync(int id);
        Task AddRouteAsync(TransportRoute route);
        void UpdateRoute(TransportRoute route);
        void RemoveRoute(TransportRoute route);

        // Schedules
        Task<PagedResult<Schedule>> GetSchedulesPagedAsync(ScheduleQueryParameters parameters);
        Task<Schedule?> GetScheduleByIdAsync(int id);
        Task AddScheduleAsync(Schedule schedule);
        void UpdateSchedule(Schedule schedule);
        void RemoveSchedule(Schedule schedule);

        Task<int> SaveChangesAsync();
    }
}
