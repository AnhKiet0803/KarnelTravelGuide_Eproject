using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace KarnelTravelGuide_BE.Entities
{
    [Table("TourSpots")]
    public class TourSpot
    {
        [Key]
        [Column("tour_spot_id")]
        public int TourSpotId { get; set; }

        [Column("tour_id")]
        public int TourId { get; set; }

        [Column("spot_id")]
        public int SpotId { get; set; }

        [Column("visit_day")]
        public int VisitDay { get; set; } = 1;

        [MaxLength(255)]
        [Column("note")]
        public string? Note { get; set; }

        // Navigations
        public virtual TourPackage? Tour { get; set; }
        public virtual TouristSpot? Spot { get; set; }
    }
}
