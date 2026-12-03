namespace KarnelTravelGuide_BE.DTOs.SystemLog
{
    public class SystemLogDto
    {
        public int LogId { get; set; }
        public int? UserId { get; set; }
        public string? Username { get; set; }
        public string ActionType { get; set; } = string.Empty;
        public string? ActionDescription { get; set; }
        public DateTime CreatedAt { get; set; }
    }
}
