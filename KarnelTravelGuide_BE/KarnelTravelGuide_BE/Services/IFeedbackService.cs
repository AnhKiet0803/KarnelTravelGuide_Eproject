using KarnelTravelGuide_BE.DTOs.Feedback;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Services
{
    public interface IFeedbackService
    {
        Task<ApiResult<FeedbackDto>> CreateFeedbackAsync(CreateFeedbackRequest request, int? userId = null);
        Task<ApiResult<List<FeedbackDto>>> GetApprovedFeedbacksAsync(string? targetType = null, int? targetId = null);
        Task<ApiResult<List<FeedbackDto>>> GetAllFeedbacksAsync();
        Task<ApiResult<bool>> ApproveFeedbackAsync(int feedbackId);
        Task<ApiResult<bool>> DeleteFeedbackAsync(int feedbackId);
    }
}
