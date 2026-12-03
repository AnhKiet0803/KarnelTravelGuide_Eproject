using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace KarnelTravelGuide_BE.Entities
{
    [Table("BookingDetails")]
    public class BookingDetail
    {
        [Key]
        [Column("detail_id")]
        public int DetailId { get; set; }

        [Column("booking_id")]
        public int BookingId { get; set; }

        [Required]
        [MaxLength(30)]
        [Column("service_category")]
        public string ServiceCategory { get; set; } = "TOUR"; // 'TOUR', 'HOTEL_ROOM', 'TRANSPORT_TICKET'

        [Column("departure_id")]
        public int? DepartureId { get; set; }

        [Column("schedule_id")]
        public int? ScheduleId { get; set; }

        [Column("service_item_id")]
        public int? ServiceItemId { get; set; }

        [Column("check_in_date")]
        public DateOnly? CheckInDate { get; set; }

        [Column("check_out_date")]
        public DateOnly? CheckOutDate { get; set; }

        [Column("quantity")]
        public int Quantity { get; set; } = 1;

        [Column("unit_price", TypeName = "decimal(10, 2)")]
        public decimal UnitPrice { get; set; }

        [Column("line_total", TypeName = "decimal(10, 2)")]
        public decimal LineTotal { get; set; }

        // Navigations
        public virtual Booking? Booking { get; set; }
        public virtual TourDeparture? Departure { get; set; }
        public virtual Schedule? Schedule { get; set; }
        public virtual ServiceItem? ServiceItem { get; set; }
    }
}
