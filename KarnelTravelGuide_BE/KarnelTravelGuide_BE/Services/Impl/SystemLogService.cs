using AutoMapper;
using KarnelTravelGuide_BE.DTOs.SystemLog;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Repositories;

namespace KarnelTravelGuide_BE.Services.Impl
{
    public class SystemLogService : ISystemLogService
    {
        private readonly ISystemLogRepository _systemLogRepository;
        private readonly IMapper _mapper;

        public SystemLogService(ISystemLogRepository systemLogRepository, IMapper mapper)
        {
            _systemLogRepository = systemLogRepository;
            _mapper = mapper;
        }

        public async Task LogAsync(string actionType, string description, int? userId = null)
        {
            var log = new SystemLog
            {
                ActionType = actionType,
                ActionDescription = description,
                UserId = userId,
                CreatedAt = DateTime.UtcNow
            };
            await _systemLogRepository.AddAsync(log);
            await _systemLogRepository.SaveChangesAsync();
        }

        public async Task<ApiResult<List<SystemLogDto>>> GetRecentLogsAsync(int count = 100)
        {
            var list = await _systemLogRepository.GetRecentLogsAsync(count);
            return ApiResult<List<SystemLogDto>>.Success(_mapper.Map<List<SystemLogDto>>(list));
        }
    }
}
