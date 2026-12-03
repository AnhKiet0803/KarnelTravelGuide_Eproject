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
    }
}
