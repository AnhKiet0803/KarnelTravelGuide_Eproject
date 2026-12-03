using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.Entities;

namespace KarnelTravelGuide_BE.Repositories
{
    public interface ILocationRepository : IBaseRepository<Location>
    {
        Task<Location?> GetWithDetailsAsync(int locationId);
    }
}
