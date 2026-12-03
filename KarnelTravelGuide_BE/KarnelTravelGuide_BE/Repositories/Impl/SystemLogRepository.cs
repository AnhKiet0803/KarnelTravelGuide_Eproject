using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.Entities;

namespace KarnelTravelGuide_BE.Repositories.Impl
{
    public class SystemLogRepository : BaseRepository<SystemLog>, ISystemLogRepository
    {
        public SystemLogRepository(KarnelTravelGuideDbContext context) : base(context)
        {
        }

        public async Task<List<SystemLog>> GetRecentLogsAsync(int count = 100)
        {
            return await DbSet
                .Include(l => l.User)
                .OrderByDescending(l => l.CreatedAt)
                .Take(count)
                .ToListAsync();
        }
    }
}
