using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.DTOs.Transport;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Repositories.Impl
{
    public class TransportRepository : ITransportRepository
    {
        private readonly KarnelTravelGuideDbContext _context;

        public TransportRepository(KarnelTravelGuideDbContext context)
        {
            _context = context;
        }

        public async Task<List<TransportRoute>> GetAllRoutesAsync()
        {
            return await _context.TransportRoutes
                .Include(r => r.DepartureLocation)
                .Include(r => r.DestinationLocation)
                .AsNoTracking()
                .ToListAsync();
        }

        public async Task<TransportRoute?> GetRouteByIdAsync(int id)
        {
            return await _context.TransportRoutes
                .Include(r => r.DepartureLocation)
                .Include(r => r.DestinationLocation)
                .FirstOrDefaultAsync(r => r.RouteId == id);
        }

        public async Task AddRouteAsync(TransportRoute route)
        {
            await _context.TransportRoutes.AddAsync(route);
        }

        public void UpdateRoute(TransportRoute route)
        {
            _context.TransportRoutes.Update(route);
        }

        public void RemoveRoute(TransportRoute route)
        {
            _context.TransportRoutes.Remove(route);
        }

        public async Task<PagedResult<Schedule>> GetSchedulesPagedAsync(ScheduleQueryParameters parameters)
        {
            var query = _context.Schedules
                .Include(s => s.Route)
                    .ThenInclude(r => r!.DepartureLocation)
                .Include(s => s.Route)
                    .ThenInclude(r => r!.DestinationLocation)
                .Include(s => s.Vehicle)
                .AsNoTracking();

            if (parameters.RouteId.HasValue)
            {
                query = query.Where(s => s.RouteId == parameters.RouteId.Value);
            }

            if (parameters.DepartureLocationId.HasValue)
            {
                query = query.Where(s => s.Route != null && s.Route.DepartureLocationId == parameters.DepartureLocationId.Value);
            }

            if (parameters.DestinationLocationId.HasValue)
            {
                query = query.Where(s => s.Route != null && s.Route.DestinationLocationId == parameters.DestinationLocationId.Value);
            }

            if (parameters.DepartureDate.HasValue)
            {
                query = query.Where(s => s.DepartureDate == parameters.DepartureDate.Value);
            }

            if (!parameters.IncludePast)
            {
                var nowLocal = DateTime.Now;
                var today = DateOnly.FromDateTime(nowLocal);
                var nowTime = TimeOnly.FromDateTime(nowLocal);
                query = query.Where(s => s.DepartureDate > today ||
                                         (s.DepartureDate == today && s.DepartureTime >= nowTime));
            }

            if (!string.IsNullOrWhiteSpace(parameters.Keyword))
            {
                var kw = parameters.Keyword.Trim().ToLower();
                query = query.Where(s => s.PickupPoint.ToLower().Contains(kw) || s.DropoffPoint.ToLower().Contains(kw));
            }

            var totalItems = await query.CountAsync();

            query = parameters.SortDirection?.ToLower() == "desc"
                ? query.OrderByDescending(s => s.DepartureDate).ThenByDescending(s => s.DepartureTime)
                : query.OrderBy(s => s.DepartureDate).ThenBy(s => s.DepartureTime);

            var items = await query
                .Skip((parameters.Page - 1) * parameters.PageSize)
                .Take(parameters.PageSize)
                .ToListAsync();

            return new PagedResult<Schedule>(items, totalItems, parameters.Page, parameters.PageSize);
        }

        public async Task<Schedule?> GetScheduleByIdAsync(int id)
        {
            return await _context.Schedules
                .Include(s => s.Route)
                    .ThenInclude(r => r!.DepartureLocation)
                .Include(s => s.Route)
                    .ThenInclude(r => r!.DestinationLocation)
                .Include(s => s.Vehicle)
                .FirstOrDefaultAsync(s => s.ScheduleId == id);
        }

        public async Task AddScheduleAsync(Schedule schedule)
        {
            await _context.Schedules.AddAsync(schedule);
        }

        public void UpdateSchedule(Schedule schedule)
        {
            _context.Schedules.Update(schedule);
        }

        public void RemoveSchedule(Schedule schedule)
        {
            _context.Schedules.Remove(schedule);
        }

        public async Task<int> SaveChangesAsync()
        {
            return await _context.SaveChangesAsync();
        }
    }
}
