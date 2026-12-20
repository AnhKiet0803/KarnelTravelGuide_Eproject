using System.Data;
using System.Data.Common;
using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.DTOs.Backup;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Services.Impl
{
    /// <summary>
    /// Database backup using SQL Server's native BACKUP DATABASE command.
    /// The .bak file is written by SQL Server on the database server itself
    /// (Backup:Directory, or the instance default backup folder when not set).
    /// Restore is intentionally not exposed through the API: it is done by a DBA
    /// with SSMS / sqlcmd because it overwrites all data.
    /// </summary>
    public class BackupService : IBackupService
    {
        private const string BackupNamePrefix = "KarnelTravelGuide";

        private readonly KarnelTravelGuideDbContext _context;
        private readonly IConfiguration _configuration;
        private readonly ISystemLogService _systemLogService;
        private readonly ILogger<BackupService> _logger;

        public BackupService(
            KarnelTravelGuideDbContext context,
            IConfiguration configuration,
            ISystemLogService systemLogService,
            ILogger<BackupService> logger)
        {
            _context = context;
            _configuration = configuration;
            _systemLogService = systemLogService;
            _logger = logger;
        }

        public async Task<ApiResult<BackupDto>> CreateBackupAsync(int? adminUserId, string? adminUsername, string? note)
        {
            var connection = _context.Database.GetDbConnection();
            var databaseName = connection.Database;
            var startedAt = DateTime.Now;
            var fileName = $"{BackupNamePrefix}_{startedAt:yyyyMMdd_HHmmss}.bak";

            try
            {
                await EnsureOpenAsync(connection);

                var directory = _configuration["Backup:Directory"];
                if (string.IsNullOrWhiteSpace(directory))
                {
                    directory = await ScalarAsync<string>(connection,
                        "SELECT CAST(SERVERPROPERTY('InstanceDefaultBackupPath') AS NVARCHAR(4000))");
                }
                if (string.IsNullOrWhiteSpace(directory))
                {
                    return ApiResult<BackupDto>.Failure("BACKUP_PATH_UNKNOWN",
                        "Backup folder is not configured (set Backup:Directory).");
                }

                // The path is interpreted by the SQL Server host (Linux container or Windows).
                var separator = directory.Contains('\\') ? "\\" : "/";
                var filePath = directory.TrimEnd('/', '\\') + separator + fileName;

                var who = string.IsNullOrWhiteSpace(adminUsername) ? "admin" : adminUsername.Trim();
                var description = string.IsNullOrWhiteSpace(note)
                    ? $"Manual backup by {who}"
                    : $"{note.Trim()} (by {who})";
                if (description.Length > 255) description = description[..255];

                using (var command = connection.CreateCommand())
                {
                    // Database name and path are passed as parameters, never concatenated into SQL.
                    command.CommandText =
                        "BACKUP DATABASE @db TO DISK = @path " +
                        "WITH COPY_ONLY, INIT, CHECKSUM, NAME = @name, DESCRIPTION = @description";
                    command.CommandTimeout = 600;
                    AddParameter(command, "@db", databaseName);
                    AddParameter(command, "@path", filePath);
                    AddParameter(command, "@name", Path.GetFileNameWithoutExtension(fileName));
                    AddParameter(command, "@description", description);
                    await command.ExecuteNonQueryAsync();
                }

                var created = (await ReadHistoryAsync(connection, databaseName, 20))
                    .FirstOrDefault(b => string.Equals(b.FilePath, filePath, StringComparison.OrdinalIgnoreCase));

                var result = created ?? new BackupDto
                {
                    BackupName = Path.GetFileNameWithoutExtension(fileName),
                    Description = description,
                    DatabaseName = databaseName,
                    FileName = fileName,
                    FilePath = filePath,
                    StartedAt = startedAt,
                    FinishedAt = DateTime.Now,
                    IsCopyOnly = true,
                    PerformedBy = who
                };

                await _systemLogService.LogAsync(SystemLogActions.DatabaseBackup,
                    $"Database backup {result.FileName} created ({FormatSize(result.SizeBytes)}). {description}", adminUserId);

                return ApiResult<BackupDto>.Success(result,
                    $"Backup {result.FileName} completed ({FormatSize(result.SizeBytes)}).");
            }
            catch (DbException ex)
            {
                _logger.LogError(ex, "Database backup failed.");
                await _systemLogService.LogAsync(SystemLogActions.DatabaseBackupFailed,
                    $"Database backup {fileName} failed: {ex.Message}", adminUserId);
                return ApiResult<BackupDto>.Failure("BACKUP_FAILED",
                    "The database backup could not be completed. Check that the SQL account has backup permission and the backup folder exists.");
            }
        }

        public async Task<ApiResult<List<BackupDto>>> GetBackupsAsync(int count = 50)
        {
            count = Math.Clamp(count, 1, 200);
            var connection = _context.Database.GetDbConnection();
            try
            {
                await EnsureOpenAsync(connection);
                var list = await ReadHistoryAsync(connection, connection.Database, count);
                return ApiResult<List<BackupDto>>.Success(list);
            }
            catch (DbException ex)
            {
                _logger.LogError(ex, "Could not read backup history.");
                return ApiResult<List<BackupDto>>.Failure("BACKUP_HISTORY_UNAVAILABLE",
                    "Backup history could not be read from SQL Server.");
            }
        }

        private static async Task<List<BackupDto>> ReadHistoryAsync(DbConnection connection, string databaseName, int count)
        {
            var list = new List<BackupDto>();
            using var command = connection.CreateCommand();
            command.CommandText = @"
SELECT TOP (@count)
    bs.backup_set_id, bs.name, bs.description, bs.database_name,
    bmf.physical_device_name, bs.backup_size, bs.compressed_backup_size,
    bs.backup_start_date, bs.backup_finish_date, bs.is_copy_only, bs.user_name
FROM msdb.dbo.backupset bs
JOIN msdb.dbo.backupmediafamily bmf ON bmf.media_set_id = bs.media_set_id
WHERE bs.database_name = @db AND bs.type = 'D'
ORDER BY bs.backup_finish_date DESC";
            AddParameter(command, "@count", count, DbType.Int32);
            AddParameter(command, "@db", databaseName);

            using var reader = await command.ExecuteReaderAsync();
            while (await reader.ReadAsync())
            {
                var path = reader.IsDBNull(4) ? string.Empty : reader.GetString(4);
                var description = reader.IsDBNull(2) ? null : reader.GetString(2);
                list.Add(new BackupDto
                {
                    BackupSetId = reader.GetInt32(0),
                    BackupName = reader.IsDBNull(1) ? string.Empty : reader.GetString(1),
                    Description = description,
                    DatabaseName = reader.GetString(3),
                    FilePath = path,
                    FileName = path.Split('/', '\\').LastOrDefault() ?? path,
                    SizeBytes = reader.IsDBNull(5) ? 0 : Convert.ToInt64(reader.GetValue(5)),
                    CompressedSizeBytes = reader.IsDBNull(6) ? null : Convert.ToInt64(reader.GetValue(6)),
                    StartedAt = reader.GetDateTime(7),
                    FinishedAt = reader.GetDateTime(8),
                    IsCopyOnly = !reader.IsDBNull(9) && reader.GetBoolean(9),
                    PerformedBy = ExtractPerformer(description) ?? (reader.IsDBNull(10) ? null : reader.GetString(10))
                });
            }
            return list;
        }

        private static string? ExtractPerformer(string? description)
        {
            if (string.IsNullOrEmpty(description)) return null;
            const string manual = "Manual backup by ";
            if (description.StartsWith(manual)) return description[manual.Length..];
            var i = description.LastIndexOf("(by ", StringComparison.Ordinal);
            return i >= 0 && description.EndsWith(')') ? description[(i + 4)..^1] : null;
        }

        private static async Task EnsureOpenAsync(DbConnection connection)
        {
            if (connection.State != ConnectionState.Open)
            {
                await connection.OpenAsync();
            }
        }

        private static async Task<T?> ScalarAsync<T>(DbConnection connection, string sql)
        {
            using var command = connection.CreateCommand();
            command.CommandText = sql;
            var value = await command.ExecuteScalarAsync();
            return value is null or DBNull ? default : (T)value;
        }

        private static void AddParameter(DbCommand command, string name, object value, DbType? type = null)
        {
            var p = command.CreateParameter();
            p.ParameterName = name;
            p.Value = value;
            if (type.HasValue) p.DbType = type.Value;
            command.Parameters.Add(p);
        }

        private static string FormatSize(long bytes) =>
            bytes >= 1024 * 1024 ? $"{bytes / 1024d / 1024d:0.0} MB" : $"{Math.Max(1, bytes / 1024)} KB";
    }
}
