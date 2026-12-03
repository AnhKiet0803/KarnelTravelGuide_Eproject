using KarnelTravelGuide_BE.Entities;

namespace KarnelTravelGuide_BE.Services
{
    public interface ITokenService
    {
        (string Token, DateTime ExpiresAt) CreateToken(User user);
    }
}
