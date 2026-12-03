using System.ComponentModel.DataAnnotations;

namespace KarnelTravelGuide_BE.DTOs.Location
{
    public class LocationDto
    {
        public int LocationId { get; set; }
        public string LocationName { get; set; } = string.Empty;
        public string Region { get; set; } = string.Empty;
        public string? ThumbnailUrl { get; set; }
        public string? Description { get; set; }
    }

    public class CreateUpdateLocationDto
    {
        [Required]
        [MaxLength(100)]
        public string LocationName { get; set; } = string.Empty;

        [Required]
        [MaxLength(50)]
        public string Region { get; set; } = string.Empty; 

        [MaxLength(500)]
        public string? ThumbnailUrl { get; set; }

        public string? Description { get; set; }
    }
}
