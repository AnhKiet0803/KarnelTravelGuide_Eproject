using KarnelTravelGuide_BE.DTOs.Notification;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Services
{
    public interface INotificationService
    {
        Task<ApiResult<List<NotificationDto>>> GetUserNotificationsAsync(int userId, bool? unreadOnly = null);
        Task<ApiResult<int>> GetUnreadCountAsync(int userId);
        Task<ApiResult<bool>> MarkAsReadAsync(int notificationId, int userId);
        Task<ApiResult<bool>> MarkAllAsReadAsync(int userId);
    }
}
