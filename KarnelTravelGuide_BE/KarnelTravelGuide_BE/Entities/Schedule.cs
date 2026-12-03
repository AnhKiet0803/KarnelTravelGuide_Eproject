using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace KarnelTravelGuide_BE.Entities
{
    [Table("Schedules")]
    public class Schedule
    {
        [Key]
        [Column("schedule_id")]
        public int ScheduleId { get; set; }

        [Column("route_id")]
        public int RouteId { get; set; }

        [Column("vehicle_id")]
        public int VehicleId { get; set; }

        [Column("departure_date")]
        public DateOnly DepartureDate { get; set; }

        [Column("departure_time")]
        public TimeOnly DepartureTime { get; set; }

        [Column("arrival_time")]
        public TimeOnly? ArrivalTime { get; set; }

        [Required]
        [MaxLength(255)]
        [Column("pickup_point")]
        public string PickupPoint { get; set; } = string.Empty;

        [Required]
        [MaxLength(255)]
        [Column("dropoff_point")]
        public string DropoffPoint { get; set; } = string.Empty;

        [Column("ticket_price", TypeName = "decimal(10, 2)")]
        public decimal TicketPrice { get; set; }

        [Column("available_seats")]
        public int AvailableSeats { get; set; }

        [Required]
        [MaxLength(50)]
        [Column("status")]
        public string Status { get; set; } = "Available"; // 'Available', 'Sold Out', 'Suspended'

        // Navigations
        public virtual TransportRoute? Route { get; set; }
        public virtual Vehicle? Vehicle { get; set; }
        public virtual ICollection<BookingDetail> BookingDetails { get; set; } = new List<BookingDetail>();
    }
}