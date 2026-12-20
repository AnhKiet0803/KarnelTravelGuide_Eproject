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
        private readonly ILogger<SystemLogService> _logger;

        public SystemLogService(ISystemLogRepository systemLogRepository, IMapper mapper, ILogger<SystemLogService> logger)
        {
            _systemLogRepository = systemLogRepository;
            _mapper = mapper;
            _logger = logger;
        }

        /// <summary>
        /// Writes an audit entry. Call it only after the main change has been saved.
        /// Never throws: a logging failure must not break the business operation.
        /// </summary>
        public async Task LogAsync(string actionType, string description, int? userId = null)
        {
            try
            {
                var log = new SystemLog
                {
                    ActionType = actionType.Length > 50 ? actionType[..50] : actionType,
                    ActionDescription = description.Length > 1000 ? description[..1000] : description,
                    UserId = userId,
                    CreatedAt = DateTime.Now
                };
                await _systemLogRepository.AddAsync(log);
                await _systemLogRepository.SaveChangesAsync();
            }
            catch (Exception ex)
            {
                _logger.LogWarning(ex, "Could not write system log {ActionType}.", actionType);
            }
        }

        public async Task<ApiResult<List<SystemLogDto>>> GetRecentLogsAsync(int count = 100)
        {
            var list = await _systemLogRepository.GetRecentLogsAsync(count);
            return ApiResult<List<SystemLogDto>>.Success(_mapper.Map<List<SystemLogDto>>(list));
        }
    }
}
