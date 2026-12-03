using System.ComponentModel.DataAnnotations;

namespace KarnelTravelGuide_BE.DTOs.Contact
{
    public class ContactDto
    {
        public int ContactId { get; set; }
        public string FullName { get; set; } = string.Empty;
        public string Email { get; set; } = string.Empty;
        public string? Phone { get; set; }
        public string? Subject { get; set; }
        public string Message { get; set; } = string.Empty;
        public bool IsResponded { get; set; }
        public DateTime CreatedAt { get; set; }
    }

    public class CreateContactRequest
    {
        [Required]
        [MaxLength(100)]
        public string FullName { get; set; } = string.Empty;

        [Required]
        [EmailAddress]
        [MaxLength(100)]
        public string Email { get; set; } = string.Empty;

        [MaxLength(20)]
        public string? Phone { get; set; }

        [MaxLength(200)]
        public string? Subject { get; set; }

        [Required]
        public string Message { get; set; } = string.Empty;
    }

    public class RespondContactRequest
    {
        [Required]
        public string ResponseMessage { get; set; } = string.Empty;
    }
}
