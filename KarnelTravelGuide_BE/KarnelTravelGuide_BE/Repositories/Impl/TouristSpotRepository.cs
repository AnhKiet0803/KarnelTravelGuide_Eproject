using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.DTOs.TouristSpot;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Repositories.Impl
{
    public class TouristSpotRepository : BaseRepository<TouristSpot>, ITouristSpotRepository
    {
        public TouristSpotRepository(KarnelTravelGuideDbContext context) : base(context)
        {
        }

        public async Task<PagedResult<TouristSpot>> GetSpotsPagedAsync(TouristSpotQueryParameters parameters)
        {
            var query = DbSet
                .Include(ts => ts.Location)
                .Include(ts => ts.Category)
                .AsNoTracking();

            if (!string.IsNullOrWhiteSpace(parameters.Keyword))
            {
                var kw = parameters.Keyword.Trim().ToLower();
                query = query.Where(ts => ts.SpotName.ToLower().Contains(kw) ||
                                          (ts.ShortSummary != null && ts.ShortSummary.ToLower().Contains(kw)) ||
                                          (ts.AddressDetail != null && ts.AddressDetail.ToLower().Contains(kw)));
            }

            if (parameters.LocationId.HasValue)
            {
                query = query.Where(ts => ts.LocationId == parameters.LocationId.Value);
            }

            if (parameters.CategoryId.HasValue)
            {
                query = query.Where(ts => ts.CategoryId == parameters.CategoryId.Value);
            }

            if (parameters.IsFeatured.HasValue)
            {
                query = query.Where(ts => ts.IsFeatured == parameters.IsFeatured.Value);
            }

            var totalItems = await query.CountAsync();

            query = parameters.SortDirection?.ToLower() == "desc"
                ? query.OrderByDescending(ts => ts.SpotId)
                : query.OrderBy(ts => ts.SpotId);

            var items = await query
                .Skip((parameters.Page - 1) * parameters.PageSize)
                .Take(parameters.PageSize)
                .ToListAsync();

            return new PagedResult<TouristSpot>(items, totalItems, parameters.Page, parameters.PageSize);
        }

        public async Task<List<TouristSpot>> GetFeaturedSpotsAsync()
        {
            return await DbSet
                .Include(ts => ts.Location)
                .Include(ts => ts.Category)
                .Where(ts => ts.IsFeatured)
                .AsNoTracking()
                .ToListAsync();
        }

        public async Task<TouristSpot?> GetSpotWithDetailsAsync(int spotId)
        {
            return await DbSet
                .Include(ts => ts.Location)
                .Include(ts => ts.Category)
                .FirstOrDefaultAsync(ts => ts.SpotId == spotId);
        }
    }
}
