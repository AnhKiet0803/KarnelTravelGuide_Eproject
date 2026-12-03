using KarnelTravelGuide_BE.DTOs.SystemLog;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Services
{
    public interface ISystemLogService
    {
        Task LogAsync(string actionType, string description, int? userId = null);
        Task<ApiResult<List<SystemLogDto>>> GetRecentLogsAsync(int count = 100);
    }
}
