using System.Security.Claims;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using KarnelTravelGuide_BE.DTOs.Notification;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Services;

namespace KarnelTravelGuide_BE.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    [Authorize]
    public class NotificationsController : ControllerBase
    {
        private readonly INotificationService _notificationService;

        public NotificationsController(INotificationService notificationService)
        {
            _notificationService = notificationService;
        }

        [HttpGet]
        public async Task<ActionResult<ApiResult<List<NotificationDto>>>> GetNotifications([FromQuery] bool? unreadOnly)
        {
            var userIdStr = User.FindFirstValue(ClaimTypes.NameIdentifier);
            if (!int.TryParse(userIdStr, out var userId))
            {
                return Unauthorized(ApiResult<List<NotificationDto>>.Failure("UNAUTHORIZED", "Unable to authenticate the user."));
            }

            var result = await _notificationService.GetUserNotificationsAsync(userId, unreadOnly);
            return Ok(result);
        }

        [HttpGet("unread-count")]
        public async Task<ActionResult<ApiResult<int>>> GetUnreadCount()
        {
            var userIdStr = User.FindFirstValue(ClaimTypes.NameIdentifier);
            if (!int.TryParse(userIdStr, out var userId))
            {
                return Unauthorized(ApiResult<int>.Failure("UNAUTHORIZED", "Unable to authenticate the user."));
            }

            var result = await _notificationService.GetUnreadCountAsync(userId);
            return Ok(result);
        }

        [HttpPut("{id}/read")]
        public async Task<ActionResult<ApiResult<bool>>> MarkAsRead(int id)
        {
            var userIdStr = User.FindFirstValue(ClaimTypes.NameIdentifier);
            if (!int.TryParse(userIdStr, out var userId))
            {
                return Unauthorized(ApiResult<bool>.Failure("UNAUTHORIZED", "Unable to authenticate the user."));
            }

            var result = await _notificationService.MarkAsReadAsync(id, userId);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }

        [HttpPut("mark-all-read")]
        public async Task<ActionResult<ApiResult<bool>>> MarkAllAsRead()
        {
            var userIdStr = User.FindFirstValue(ClaimTypes.NameIdentifier);
            if (!int.TryParse(userIdStr, out var userId))
            {
                return Unauthorized(ApiResult<bool>.Failure("UNAUTHORIZED", "Unable to authenticate the user."));
            }

            var result = await _notificationService.MarkAllAsReadAsync(userId);
            return Ok(result);
        }
    }
}
