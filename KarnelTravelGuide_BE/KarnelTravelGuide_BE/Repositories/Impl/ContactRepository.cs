using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.Entities;

namespace KarnelTravelGuide_BE.Repositories.Impl
{
    public class ContactRepository : BaseRepository<Contact>, IContactRepository
    {
        public ContactRepository(KarnelTravelGuideDbContext context) : base(context)
        {
        }
    }
}
