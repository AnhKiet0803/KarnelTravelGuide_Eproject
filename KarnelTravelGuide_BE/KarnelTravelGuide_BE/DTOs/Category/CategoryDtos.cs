using System.ComponentModel.DataAnnotations;

namespace KarnelTravelGuide_BE.DTOs.Category
{
    public class CategoryTypeDto
    {
        public int CategoryId { get; set; }
        public string CategoryName { get; set; } = string.Empty;
        public string? Description { get; set; }
    }

    public class CreateUpdateCategoryTypeDto
    {
        [Required]
        [MaxLength(100)]
        public string CategoryName { get; set; } = string.Empty;

        [MaxLength(500)]
        public string? Description { get; set; }
    }
}
