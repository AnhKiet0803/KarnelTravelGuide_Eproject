using AutoMapper;
using KarnelTravelGuide_BE.DTOs.Feedback;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Repositories;

namespace KarnelTravelGuide_BE.Services.Impl
{
    public class FeedbackService : IFeedbackService
    {
        private readonly IFeedbackRepository _feedbackRepository;
        private readonly IMapper _mapper;

        public FeedbackService(IFeedbackRepository feedbackRepository, IMapper mapper)
        {
            _feedbackRepository = feedbackRepository;
            _mapper = mapper;
        }

        public async Task<ApiResult<FeedbackDto>> CreateFeedbackAsync(CreateFeedbackRequest request, int? userId = null)
        {
            var feedback = _mapper.Map<Feedback>(request);
            feedback.UserId = userId;
            feedback.IsApproved = false; // Requires admin moderation
            feedback.CreatedAt = DateTime.UtcNow;

            await _feedbackRepository.AddAsync(feedback);
            await _feedbackRepository.SaveChangesAsync();

            return ApiResult<FeedbackDto>.Success(_mapper.Map<FeedbackDto>(feedback), "Thank you for submitting your feedback! Your review will be displayed once approved.");
        }

        public async Task<ApiResult<List<FeedbackDto>>> GetApprovedFeedbacksAsync(string? targetType = null, int? targetId = null)
        {
            var list = await _feedbackRepository.GetApprovedFeedbacksAsync(targetType, targetId);
            return ApiResult<List<FeedbackDto>>.Success(_mapper.Map<List<FeedbackDto>>(list));
        }

        public async Task<ApiResult<List<FeedbackDto>>> GetAllFeedbacksAsync()
        {
            var list = await _feedbackRepository.GetAllAsync();
            return ApiResult<List<FeedbackDto>>.Success(_mapper.Map<List<FeedbackDto>>(list));
        }

        public async Task<ApiResult<bool>> ApproveFeedbackAsync(int feedbackId)
        {
            var feedback = await _feedbackRepository.GetByIdAsync(feedbackId);
            if (feedback == null)
            {
                return ApiResult<bool>.Failure("FEEDBACK_NOT_FOUND", "Feedback not found.");
            }

            feedback.IsApproved = true;
            _feedbackRepository.Update(feedback);
            await _feedbackRepository.SaveChangesAsync();

            return ApiResult<bool>.Success(true, "Feedback approved successfully.");
        }

        public async Task<ApiResult<bool>> DeleteFeedbackAsync(int feedbackId)
        {
            var feedback = await _feedbackRepository.GetByIdAsync(feedbackId);
            if (feedback == null)
            {
                return ApiResult<bool>.Failure("FEEDBACK_NOT_FOUND", "Feedback not found.");
            }

            _feedbackRepository.Remove(feedback);
            await _feedbackRepository.SaveChangesAsync();
            return ApiResult<bool>.Success(true, "Feedback deleted successfully.");
        }
    }
}