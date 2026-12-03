using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.Entities;

namespace KarnelTravelGuide_BE.Repositories.Impl
{
    public class FeedbackRepository : BaseRepository<Feedback>, IFeedbackRepository
    {
        public FeedbackRepository(KarnelTravelGuideDbContext context) : base(context)
        {
        }

        public async Task<List<Feedback>> GetApprovedFeedbacksAsync(string? targetType = null, int? targetId = null)
        {
            var query = DbSet.Where(f => f.IsApproved);
            if (!string.IsNullOrWhiteSpace(targetType))
            {
                query = query.Where(f => f.TargetType == targetType);
            }
            if (targetId.HasValue)
            {
                query = query.Where(f => f.TargetId == targetId.Value);
            }
            return await query.OrderByDescending(f => f.CreatedAt).ToListAsync();
        }
    }
}
