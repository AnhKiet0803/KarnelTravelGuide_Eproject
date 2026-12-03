using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace KarnelTravelGuide_BE.Entities
{
    [Table("TransportRoutes")]
    public class TransportRoute
    {
        [Key]
        [Column("route_id")]
        public int RouteId { get; set; }

        [Column("departure_location_id")]
        public int DepartureLocationId { get; set; }

        [Column("destination_location_id")]
        public int DestinationLocationId { get; set; }

        [Column("distance_km", TypeName = "decimal(6, 2)")]
        public decimal? DistanceKm { get; set; }

        [MaxLength(50)]
        [Column("estimated_duration")]
        public string? EstimatedDuration { get; set; }

        [MaxLength(500)]
        [Column("route_description")]
        public string? RouteDescription { get; set; }

        // Navigations
        public virtual Location? DepartureLocation { get; set; }
        public virtual Location? DestinationLocation { get; set; }
        public virtual ICollection<Schedule> Schedules { get; set; } = new List<Schedule>();
    }
}
