using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.Entities;

namespace KarnelTravelGuide_BE.Repositories.Impl
{
    public class VehicleRepository : BaseRepository<Vehicle>, IVehicleRepository
    {
        public VehicleRepository(KarnelTravelGuideDbContext context) : base(context)
        {
        }
    }
}
