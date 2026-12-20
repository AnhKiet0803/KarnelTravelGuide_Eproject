using KarnelTravelGuide_BE.DTOs.Backup;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Services
{
    public interface IBackupService
    {
        /// <summary>Runs a full COPY_ONLY SQL Server backup (.bak) of the application database.</summary>
        Task<ApiResult<BackupDto>> CreateBackupAsync(int? adminUserId, string? adminUsername, string? note);

        /// <summary>Lists backup history of the application database from msdb.</summary>
        Task<ApiResult<List<BackupDto>>> GetBackupsAsync(int count = 50);
    }
}
