using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.Entities;

namespace KarnelTravelGuide_BE.Repositories.Impl
{
    public class UserRepository : BaseRepository<User>, IUserRepository
    {
        public UserRepository(KarnelTravelGuideDbContext context) : base(context)
        {
        }

        public async Task<User?> FindByEmailAsync(string email)
        {
            var normalized = email.Trim().ToLowerInvariant();
            return await DbSet.FirstOrDefaultAsync(u => u.Email.ToLower() == normalized);
        }

        public async Task<User?> FindByUsernameAsync(string username)
        {
            var normalized = username.Trim().ToLowerInvariant();
            return await DbSet.FirstOrDefaultAsync(u => u.Username.ToLower() == normalized);
        }

        public async Task<User?> FindByUsernameOrEmailAsync(string usernameOrEmail)
        {
            var normalized = usernameOrEmail.Trim().ToLowerInvariant();
            return await DbSet.FirstOrDefaultAsync(u =>
                u.Username.ToLower() == normalized || u.Email.ToLower() == normalized);
        }

        public async Task<(List<User> Items, int Total)> GetPagedAsync(string? keyword, string? role, bool? isActive, int page, int pageSize)
        {
            var query = DbSet.AsNoTracking().AsQueryable();

            if (!string.IsNullOrWhiteSpace(keyword))
            {
                var k = keyword.Trim().ToLower();
                query = query.Where(u =>
                    u.Username.ToLower().Contains(k) ||
                    u.FullName.ToLower().Contains(k) ||
                    u.Email.ToLower().Contains(k) ||
                    (u.Phone != null && u.Phone.Contains(k)) ||
                    (u.Address != null && u.Address.ToLower().Contains(k)));
            }

            if (!string.IsNullOrWhiteSpace(role))
            {
                query = query.Where(u => u.Role == role);
            }

            if (isActive.HasValue)
            {
                query = query.Where(u => u.IsActive == isActive.Value);
            }

            var total = await query.CountAsync();
            var items = await query
                .OrderBy(u => u.UserId)
                .Skip((page - 1) * pageSize)
                .Take(pageSize)
                .ToListAsync();

            return (items, total);
        }
    }
}
