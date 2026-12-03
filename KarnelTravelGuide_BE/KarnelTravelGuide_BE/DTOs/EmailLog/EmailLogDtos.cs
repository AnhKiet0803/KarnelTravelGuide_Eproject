namespace KarnelTravelGuide_BE.DTOs.EmailLog
{
    public class EmailLogDto
    {
        public int EmailLogId { get; set; }
        public int? BookingId { get; set; }
        public int? UserId { get; set; }
        public string EmailType { get; set; } = string.Empty;
        public string RecipientEmail { get; set; } = string.Empty;
        public string Subject { get; set; } = string.Empty;
        public string BodyContent { get; set; } = string.Empty;
        public string SendStatus { get; set; } = string.Empty;
        public string? ErrorMessage { get; set; }
        public DateTime? SentAt { get; set; }
        public DateTime CreatedAt { get; set; }
    }
}
