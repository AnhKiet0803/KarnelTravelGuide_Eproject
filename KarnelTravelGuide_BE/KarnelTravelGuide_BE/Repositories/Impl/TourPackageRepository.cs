using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.DTOs.Tour;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Repositories.Impl
{
    public class TourPackageRepository : BaseRepository<TourPackage>, ITourPackageRepository
    {
        public TourPackageRepository(KarnelTravelGuideDbContext context) : base(context)
        {
        }

        public async Task<PagedResult<TourPackage>> GetToursPagedAsync(TourQueryParameters parameters)
        {
            var today = DateOnly.FromDateTime(DateTime.Now);
            var query = DbSet
                .Include(t => t.DepartureLocation)
                .Include(t => t.DestinationLocation)
                .Include(t => t.Departures
                    .Where(d => parameters.IncludePast || d.DepartureDate >= today)
                    .OrderBy(d => d.DepartureDate))
                .AsNoTracking();

            if (!string.IsNullOrWhiteSpace(parameters.Keyword))
            {
                var kw = parameters.Keyword.Trim().ToLower();
                query = query.Where(t => t.TourName.ToLower().Contains(kw) ||
                                         t.TourCode.ToLower().Contains(kw) ||
                                         (t.ShortIntro != null && t.ShortIntro.ToLower().Contains(kw)));
            }

            if (parameters.DepartureLocationId.HasValue)
            {
                query = query.Where(t => t.DepartureLocationId == parameters.DepartureLocationId.Value);
            }

            if (parameters.DestinationLocationId.HasValue)
            {
                query = query.Where(t => t.DestinationLocationId == parameters.DestinationLocationId.Value);
            }

            if (parameters.DurationDays.HasValue)
            {
                query = query.Where(t => t.DurationDays == parameters.DurationDays.Value);
            }

            if (parameters.MinPrice.HasValue)
            {
                query = query.Where(t => t.StandardPrice >= parameters.MinPrice.Value);
            }

            if (parameters.MaxPrice.HasValue)
            {
                query = query.Where(t => t.StandardPrice <= parameters.MaxPrice.Value);
            }

            if (parameters.IsFeatured.HasValue)
            {
                query = query.Where(t => t.IsFeatured == parameters.IsFeatured.Value);
            }

            var totalItems = await query.CountAsync();

            query = parameters.SortDirection?.ToLower() == "desc"
                ? query.OrderByDescending(t => t.TourId)
                : query.OrderBy(t => t.TourId);

            var items = await query
                .Skip((parameters.Page - 1) * parameters.PageSize)
                .Take(parameters.PageSize)
                .ToListAsync();

            return new PagedResult<TourPackage>(items, totalItems, parameters.Page, parameters.PageSize);
        }

        public async Task<TourPackage?> GetTourDetailAsync(int tourId)
        {
            var today = DateOnly.FromDateTime(DateTime.Now);
            return await DbSet
                .Include(t => t.DepartureLocation)
                .Include(t => t.DestinationLocation)
                .Include(t => t.Itineraries.OrderBy(i => i.DayNumber))
                .Include(t => t.TourSpots)
                    .ThenInclude(ts => ts.Spot)
                .Include(t => t.IncludedServicesList)
                    .ThenInclude(s => s.Provider)
                .Include(t => t.IncludedServicesList)
                    .ThenInclude(s => s.Vehicle)
                .Include(t => t.Departures
                    .Where(d => d.DepartureDate >= today)
                    .OrderBy(d => d.DepartureDate))
                .FirstOrDefaultAsync(t => t.TourId == tourId);
        }

        public async Task<TourPackage?> GetTourByCodeAsync(string tourCode)
        {
            var today = DateOnly.FromDateTime(DateTime.Now);
            var normalized = tourCode.Trim().ToUpper();
            return await DbSet
                .Include(t => t.DepartureLocation)
                .Include(t => t.DestinationLocation)
                .Include(t => t.Itineraries)
                .Include(t => t.Departures
                    .Where(d => d.DepartureDate >= today)
                    .OrderBy(d => d.DepartureDate))
                .FirstOrDefaultAsync(t => t.TourCode.ToUpper() == normalized);
        }

        public async Task<List<TourEffectivePrice>> GetEffectivePricesAsync()
        {
            return await Context.TourEffectivePrices.AsNoTracking().ToListAsync();
        }

        public async Task<TourEffectivePrice?> GetEffectivePriceByTourIdAsync(int tourId)
        {
            return await Context.TourEffectivePrices.FirstOrDefaultAsync(p => p.TourId == tourId);
        }

        public async Task<List<TourDeparture>> GetDeparturesByTourIdAsync(int tourId)
        {
            var today = DateOnly.FromDateTime(DateTime.Now);
            return await Context.TourDepartures
                .Where(d => d.TourId == tourId && d.DepartureDate >= today)
                .OrderBy(d => d.DepartureDate)
                .AsNoTracking()
                .ToListAsync();
        }

        public async Task<TourDeparture?> GetDepartureByIdAsync(int departureId)
        {
            return await Context.TourDepartures
                .Include(d => d.Tour)
                .FirstOrDefaultAsync(d => d.DepartureId == departureId);
        }

        public async Task AddDepartureAsync(TourDeparture departure)
        {
            await Context.TourDepartures.AddAsync(departure);
        }

        public void UpdateDeparture(TourDeparture departure)
        {
            Context.TourDepartures.Update(departure);
        }
    }
}
