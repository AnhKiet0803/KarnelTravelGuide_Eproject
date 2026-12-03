using System.ComponentModel.DataAnnotations;

namespace KarnelTravelGuide_BE.DTOs.Feedback
{
    public class FeedbackDto
    {
        public int FeedbackId { get; set; }
        public int? UserId { get; set; }
        public string TargetType { get; set; } = "GENERAL";
        public int? TargetId { get; set; }
        public string FullName { get; set; } = string.Empty;
        public string Email { get; set; } = string.Empty;
        public int Rating { get; set; }
        public string? Title { get; set; }
        public string Content { get; set; } = string.Empty;
        public bool IsApproved { get; set; }
        public DateTime CreatedAt { get; set; }
    }

    public class CreateFeedbackRequest
    {
        public string TargetType { get; set; } = "GENERAL"; // 'TOUR', 'PROVIDER', 'SPOT', 'GENERAL'
        public int? TargetId { get; set; }

        [Required]
        [MaxLength(100)]
        public string FullName { get; set; } = string.Empty;

        [Required]
        [EmailAddress]
        [MaxLength(100)]
        public string Email { get; set; } = string.Empty;

        [Range(1, 5)]
        public int Rating { get; set; } = 5;

        [MaxLength(200)]
        public string? Title { get; set; }

        [Required]
        public string Content { get; set; } = string.Empty;
    }
}
