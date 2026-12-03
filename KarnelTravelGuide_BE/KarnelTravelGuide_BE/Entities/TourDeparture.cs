using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace KarnelTravelGuide_BE.Entities
{
    [Table("TourDepartures")]
    public class TourDeparture
    {
        [Key]
        [Column("departure_id")]
        public int DepartureId { get; set; }

        [Column("tour_id")]
        public int TourId { get; set; }

        [Column("departure_date")]
        public DateOnly DepartureDate { get; set; }

        [Column("return_date")]
        public DateOnly ReturnDate { get; set; }

        [Column("max_slots")]
        public int MaxSlots { get; set; }

        [Column("booked_slots")]
        public int BookedSlots { get; set; } = 0;

        [Column("price_override", TypeName = "decimal(10, 2)")]
        public decimal? PriceOverride { get; set; }

        [Required]
        [MaxLength(50)]
        [Column("status")]
        public string Status { get; set; } = "Available"; // 'Available', 'Almost Full', 'Sold Out', 'Departed'

        // Navigations
        public virtual TourPackage? Tour { get; set; }
        public virtual ICollection<BookingDetail> BookingDetails { get; set; } = new List<BookingDetail>();
    }
}