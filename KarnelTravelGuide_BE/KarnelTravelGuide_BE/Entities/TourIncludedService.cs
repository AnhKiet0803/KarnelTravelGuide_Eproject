using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace KarnelTravelGuide_BE.Entities
{
    [Table("TourIncludedServices")]
    public class TourIncludedService
    {
        [Key]
        [Column("tour_service_id")]
        public int TourServiceId { get; set; }

        [Column("tour_id")]
        public int TourId { get; set; }

        [Required]
        [MaxLength(20)]
        [Column("service_role")]
        public string ServiceRole { get; set; } = "ACCOMMODATION"; // 'ACCOMMODATION', 'TRANSPORT'

        [Column("provider_id")]
        public int? ProviderId { get; set; }

        [Column("vehicle_id")]
        public int? VehicleId { get; set; }

        [MaxLength(255)]
        [Column("note")]
        public string? Note { get; set; }

        // Navigations
        public virtual TourPackage? Tour { get; set; }
        public virtual ServiceProvider? Provider { get; set; }
        public virtual Vehicle? Vehicle { get; set; }
    }
}
