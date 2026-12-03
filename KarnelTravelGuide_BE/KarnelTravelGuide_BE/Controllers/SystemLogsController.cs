using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using KarnelTravelGuide_BE.DTOs.SystemLog;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Services;

namespace KarnelTravelGuide_BE.Controllers
{
    [ApiController]
    [Route("api/system-logs")]
    [Authorize(Roles = "Admin")]
    public class SystemLogsController : ControllerBase
    {
        private readonly ISystemLogService _systemLogService;

        public SystemLogsController(ISystemLogService systemLogService)
        {
            _systemLogService = systemLogService;
        }

        [HttpGet]
        public async Task<ActionResult<ApiResult<List<SystemLogDto>>>> GetRecentLogs([FromQuery] int count = 100)
        {
            var result = await _systemLogService.GetRecentLogsAsync(count);
            return Ok(result);
        }
    }
}
