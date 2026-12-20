using System.ComponentModel.DataAnnotations;

namespace KarnelTravelGuide_BE.DTOs.Backup
{
    public class CreateBackupRequest
    {
        [MaxLength(200)]
        public string? Note { get; set; }
    }

    public class BackupDto
    {
        public int BackupSetId { get; set; }
        public string BackupName { get; set; } = string.Empty;
        public string? Description { get; set; }
        public string DatabaseName { get; set; } = string.Empty;
        public string FileName { get; set; } = string.Empty;
        public string FilePath { get; set; } = string.Empty;
        public long SizeBytes { get; set; }
        public long? CompressedSizeBytes { get; set; }
        public DateTime StartedAt { get; set; }
        public DateTime FinishedAt { get; set; }
        public bool IsCopyOnly { get; set; }
        public string? PerformedBy { get; set; }
    }
}
