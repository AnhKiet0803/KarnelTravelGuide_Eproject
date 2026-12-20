using System.ComponentModel.DataAnnotations;
using KarnelTravelGuide_BE.DTOs.Common;
using KarnelTravelGuide_BE.DTOs.Location;
using KarnelTravelGuide_BE.DTOs.Vehicle;

namespace KarnelTravelGuide_BE.DTOs.Transport
{
    public class TransportRouteDto
    {
        public int RouteId { get; set; }
        public int DepartureLocationId { get; set; }
        public string? DepartureLocationName { get; set; }
        public int DestinationLocationId { get; set; }
        public string? DestinationLocationName { get; set; }
        public decimal? DistanceKm { get; set; }
        public string? EstimatedDuration { get; set; }
        public string? RouteDescription { get; set; }
    }

    public class CreateUpdateTransportRouteDto
    {
        [Required]
        public int DepartureLocationId { get; set; }

        [Required]
        public int DestinationLocationId { get; set; }

        public decimal? DistanceKm { get; set; }

        [MaxLength(50)]
        public string? EstimatedDuration { get; set; }

        [MaxLength(500)]
        public string? RouteDescription { get; set; }
    }

    public class ScheduleDto
    {
        public int ScheduleId { get; set; }
        public int RouteId { get; set; }
        public string? DepartureLocationName { get; set; }
        public string? DestinationLocationName { get; set; }
        public int VehicleId { get; set; }
        public string? VehicleName { get; set; }
        public string? VehicleType { get; set; }
        public DateOnly DepartureDate { get; set; }
        public TimeOnly DepartureTime { get; set; }
        public TimeOnly? ArrivalTime { get; set; }
        public string PickupPoint { get; set; } = string.Empty;
        public string DropoffPoint { get; set; } = string.Empty;
        public decimal TicketPrice { get; set; }
        public int AvailableSeats { get; set; }
        public string Status { get; set; } = "Available";
    }

    public class CreateUpdateScheduleDto
    {
        [Required]
        public int RouteId { get; set; }

        [Required]
        public int VehicleId { get; set; }

        [Required]
        public DateOnly DepartureDate { get; set; }

        [Required]
        public TimeOnly DepartureTime { get; set; }

        public TimeOnly? ArrivalTime { get; set; }

        [Required]
        [MaxLength(255)]
        public string PickupPoint { get; set; } = string.Empty;

        [Required]
        [MaxLength(255)]
        public string DropoffPoint { get; set; } = string.Empty;

        [Range(0, 10000)]
        public decimal TicketPrice { get; set; }

        [Range(0, 100)]
        public int AvailableSeats { get; set; }

        [MaxLength(50)]
        public string Status { get; set; } = "Available";
    }

    public class ScheduleQueryParameters : QueryParameters
    {
        public int? RouteId { get; set; }
        public int? DepartureLocationId { get; set; }
        public int? DestinationLocationId { get; set; }
        public DateOnly? DepartureDate { get; set; }
        public bool IncludePast { get; set; } = false;
    }
}