using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.Entities;

namespace KarnelTravelGuide_BE.Repositories.Impl
{
    public class NotificationRepository : BaseRepository<Notification>, INotificationRepository
    {
        public NotificationRepository(KarnelTravelGuideDbContext context) : base(context)
        {
        }

        public async Task<List<Notification>> GetByUserIdAsync(int userId, bool? unreadOnly = null)
        {
            var query = DbSet.Where(n => n.UserId == userId);
            if (unreadOnly.HasValue && unreadOnly.Value)
            {
                query = query.Where(n => !n.IsRead);
            }
            return await query.OrderByDescending(n => n.CreatedAt).ToListAsync();
        }

        public async Task<int> GetUnreadCountAsync(int userId)
        {
            return await DbSet.CountAsync(n => n.UserId == userId && !n.IsRead);
        }

        public async Task MarkAllAsReadAsync(int userId)
        {
            var unread = await DbSet.Where(n => n.UserId == userId && !n.IsRead).ToListAsync();
            foreach (var n in unread)
            {
                n.IsRead = true;
            }
            await Context.SaveChangesAsync();
        }
    }
}
