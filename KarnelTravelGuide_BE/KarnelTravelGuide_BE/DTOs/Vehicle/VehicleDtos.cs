using System.ComponentModel.DataAnnotations;

namespace KarnelTravelGuide_BE.DTOs.Vehicle
{
    public class VehicleDto
    {
        public int VehicleId { get; set; }
        public string VehicleName { get; set; } = string.Empty;
        public string VehicleType { get; set; } = string.Empty;
        public string? LicensePlate { get; set; }
        public int TotalSeats { get; set; }
        public string? Amenities { get; set; }
        public string? Description { get; set; }
        public string? ThumbnailUrl { get; set; }
        public bool IsActive { get; set; }
    }

    public class CreateUpdateVehicleDto
    {
        [Required]
        [MaxLength(100)]
        public string VehicleName { get; set; } = string.Empty;

        [Required]
        [MaxLength(50)]
        public string VehicleType { get; set; } = "TouristCar"; // 'Limousine', 'SleeperBus', 'TouristCar'

        [MaxLength(30)]
        public string? LicensePlate { get; set; }

        [Range(1, 100)]
        public int TotalSeats { get; set; }

        [MaxLength(500)]
        public string? Amenities { get; set; }

        public string? Description { get; set; }

        [MaxLength(500)]
        public string? ThumbnailUrl { get; set; }

        public bool IsActive { get; set; } = true;
    }
}
