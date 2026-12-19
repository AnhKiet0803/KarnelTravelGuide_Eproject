using KarnelTravelGuide_BE.Entities;

namespace KarnelTravelGuide_BE.Repositories
{
    public interface IUserRepository : IBaseRepository<User>
    {
        Task<User?> FindByEmailAsync(string email);
        Task<User?> FindByUsernameAsync(string username);
        Task<User?> FindByUsernameOrEmailAsync(string usernameOrEmail);
        Task<(List<User> Items, int Total)> GetPagedAsync(string? keyword, string? role, bool? isActive, int page, int pageSize);
    }
}
