using AutoMapper;
using KarnelTravelGuide_BE.DTOs.Notification;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Repositories;

namespace KarnelTravelGuide_BE.Services.Impl
{
    public class NotificationService : INotificationService
    {
        private readonly INotificationRepository _notificationRepository;
        private readonly IMapper _mapper;

        public NotificationService(INotificationRepository notificationRepository, IMapper mapper)
        {
            _notificationRepository = notificationRepository;
            _mapper = mapper;
        }

        public async Task<ApiResult<List<NotificationDto>>> GetUserNotificationsAsync(int userId, bool? unreadOnly = null)
        {
            var list = await _notificationRepository.GetByUserIdAsync(userId, unreadOnly);
            return ApiResult<List<NotificationDto>>.Success(_mapper.Map<List<NotificationDto>>(list));
        }

        public async Task<ApiResult<int>> GetUnreadCountAsync(int userId)
        {
            var count = await _notificationRepository.GetUnreadCountAsync(userId);
            return ApiResult<int>.Success(count);
        }

        public async Task<ApiResult<bool>> MarkAsReadAsync(int notificationId, int userId)
        {
            var notif = await _notificationRepository.GetByIdAsync(notificationId);
            if (notif == null || notif.UserId != userId)
            {
                return ApiResult<bool>.Failure("NOT_FOUND", "Notification not found.");
            }

            notif.IsRead = true;
            await _notificationRepository.SaveChangesAsync();
            return ApiResult<bool>.Success(true);
        }

        public async Task<ApiResult<bool>> MarkAllAsReadAsync(int userId)
        {
            await _notificationRepository.MarkAllAsReadAsync(userId);
            return ApiResult<bool>.Success(true, "All notifications marked as read.");
        }
    }
}