using System.Security.Claims;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using KarnelTravelGuide_BE.DTOs.Feedback;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Services;

namespace KarnelTravelGuide_BE.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class FeedbacksController : ControllerBase
    {
        private readonly IFeedbackService _feedbackService;

        public FeedbacksController(IFeedbackService feedbackService)
        {
            _feedbackService = feedbackService;
        }

        [HttpGet]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<List<FeedbackDto>>>> GetApproved(
            [FromQuery] string? targetType,
            [FromQuery] int? targetId)
        {
            var result = await _feedbackService.GetApprovedFeedbacksAsync(targetType, targetId);
            return Ok(result);
        }

        [HttpGet("all")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<List<FeedbackDto>>>> GetAll()
        {
            var result = await _feedbackService.GetAllFeedbacksAsync();
            return Ok(result);
        }

        [HttpPost]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<FeedbackDto>>> Create([FromBody] CreateFeedbackRequest request)
        {
            int? userId = null;
            var userIdStr = User.FindFirstValue(ClaimTypes.NameIdentifier);
            if (int.TryParse(userIdStr, out var id))
            {
                userId = id;
            }

            var result = await _feedbackService.CreateFeedbackAsync(request, userId);
            return Ok(result);
        }

        [HttpPut("{id}/approve")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<bool>>> Approve(int id)
        {
            var result = await _feedbackService.ApproveFeedbackAsync(id);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }

        [HttpDelete("{id}")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<bool>>> Delete(int id)
        {
            var result = await _feedbackService.DeleteFeedbackAsync(id);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }
    }
}
