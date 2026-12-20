using System.Security.Claims;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using KarnelTravelGuide_BE.DTOs.Backup;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Services;

namespace KarnelTravelGuide_BE.Controllers
{
    [ApiController]
    [Route("api/backups")]
    [Authorize(Roles = "Admin")]
    public class BackupsController : ControllerBase
    {
        private readonly IBackupService _backupService;

        public BackupsController(IBackupService backupService)
        {
            _backupService = backupService;
        }

        [HttpGet]
        public async Task<ActionResult<ApiResult<List<BackupDto>>>> GetBackups([FromQuery] int count = 50)
        {
            var result = await _backupService.GetBackupsAsync(count);
            if (!result.IsSuccess)
            {
                return StatusCode(StatusCodes.Status500InternalServerError, result);
            }
            return Ok(result);
        }

        [HttpPost]
        public async Task<ActionResult<ApiResult<BackupDto>>> CreateBackup([FromBody] CreateBackupRequest? request)
        {
            int? userId = int.TryParse(User.FindFirstValue(ClaimTypes.NameIdentifier), out var id) ? id : null;
            var username = User.FindFirstValue(ClaimTypes.Name);

            var result = await _backupService.CreateBackupAsync(userId, username, request?.Note);
            if (!result.IsSuccess)
            {
                return StatusCode(StatusCodes.Status500InternalServerError, result);
            }
            return Ok(result);
        }
    }
}
