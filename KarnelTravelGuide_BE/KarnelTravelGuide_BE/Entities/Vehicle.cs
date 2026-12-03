using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace KarnelTravelGuide_BE.Entities
{
    [Table("Vehicles")]
    public class Vehicle
    {
        [Key]
        [Column("vehicle_id")]
        public int VehicleId { get; set; }

        [Required]
        [MaxLength(100)]
        [Column("vehicle_name")]
        public string VehicleName { get; set; } = string.Empty;

        [Required]
        [MaxLength(50)]
        [Column("vehicle_type")]
        public string VehicleType { get; set; } = "TouristCar"; // 'Limousine', 'SleeperBus', 'TouristCar'

        [MaxLength(30)]
        [Column("license_plate")]
        public string? LicensePlate { get; set; }

        [Column("total_seats")]
        public int TotalSeats { get; set; }

        [MaxLength(500)]
        [Column("amenities")]
        public string? Amenities { get; set; }

        [Column("description")]
        public string? Description { get; set; }

        [MaxLength(500)]
        [Column("thumbnail_url")]
        public string? ThumbnailUrl { get; set; }

        [Column("is_active")]
        public bool IsActive { get; set; } = true;

        // Navigations
        public virtual ICollection<Schedule> Schedules { get; set; } = new List<Schedule>();
    }
}
