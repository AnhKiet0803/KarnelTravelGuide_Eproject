using KarnelTravelGuide_BE.Entities;

namespace KarnelTravelGuide_BE.Repositories
{
    public interface IEmailLogRepository : IBaseRepository<EmailLog>
    {
        Task<List<EmailLog>> GetPendingEmailsAsync(int take = 50);
    }
}
