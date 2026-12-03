using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace KarnelTravelGuide_BE.Entities
{
    [Table("TourItineraries")]
    public class TourItinerary
    {
        [Key]
        [Column("itinerary_id")]
        public int ItineraryId { get; set; }

        [Column("tour_id")]
        public int TourId { get; set; }

        [Column("day_number")]
        public int DayNumber { get; set; }

        [Required]
        [MaxLength(255)]
        [Column("title")]
        public string Title { get; set; } = string.Empty;

        [Required]
        [Column("description")]
        public string Description { get; set; } = string.Empty;

        [MaxLength(100)]
        [Column("meals_included")]
        public string? MealsIncluded { get; set; }

        // Navigations
        public virtual TourPackage? Tour { get; set; }
    }
}
