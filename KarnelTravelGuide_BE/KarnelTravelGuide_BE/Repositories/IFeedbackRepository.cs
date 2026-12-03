using KarnelTravelGuide_BE.Entities;

namespace KarnelTravelGuide_BE.Repositories
{
    public interface IFeedbackRepository : IBaseRepository<Feedback>
    {
        Task<List<Feedback>> GetApprovedFeedbacksAsync(string? targetType = null, int? targetId = null);
    }
}
