using KarnelTravelGuide_BE.Entities;

namespace KarnelTravelGuide_BE.Repositories
{
    public interface ISystemLogRepository : IBaseRepository<SystemLog>
    {
        Task<List<SystemLog>> GetRecentLogsAsync(int count = 100);
    }
}
