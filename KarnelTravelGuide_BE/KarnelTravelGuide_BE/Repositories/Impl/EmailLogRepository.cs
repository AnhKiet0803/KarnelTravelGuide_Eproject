using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.Entities;

namespace KarnelTravelGuide_BE.Repositories.Impl
{
    public class EmailLogRepository : BaseRepository<EmailLog>, IEmailLogRepository
    {
        public EmailLogRepository(KarnelTravelGuideDbContext context) : base(context)
        {
        }

        public async Task<List<EmailLog>> GetPendingEmailsAsync(int take = 50)
        {
            return await DbSet
                .Where(e => e.SendStatus == "PENDING")
                .OrderBy(e => e.CreatedAt)
                .Take(take)
                .ToListAsync();
        }
    }
}
