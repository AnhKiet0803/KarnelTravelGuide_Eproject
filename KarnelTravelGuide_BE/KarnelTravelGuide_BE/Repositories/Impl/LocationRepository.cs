using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.Entities;

namespace KarnelTravelGuide_BE.Repositories.Impl
{
    public class LocationRepository : BaseRepository<Location>, ILocationRepository
    {
        public LocationRepository(KarnelTravelGuideDbContext context) : base(context)
        {
        }

        public async Task<Location?> GetWithDetailsAsync(int locationId)
        {
            return await DbSet
                .Include(l => l.TouristSpots)
                .Include(l => l.ServiceProviders)
                .FirstOrDefaultAsync(l => l.LocationId == locationId);
        }
    }
}
