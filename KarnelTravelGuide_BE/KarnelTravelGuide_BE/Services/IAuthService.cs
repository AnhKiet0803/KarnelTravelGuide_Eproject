using KarnelTravelGuide_BE.DTOs.Auth;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Services
{
    public interface IAuthService
    {
        Task<ApiResult<AuthResponse>> RegisterAsync(RegisterRequest request);
        Task<ApiResult<AuthResponse>> LoginAsync(LoginRequest request);
        Task<ApiResult<UserResponse>> GetProfileAsync(int userId);
        Task<ApiResult<UserResponse>> UpdateProfileAsync(int userId, UpdateProfileRequest request);
        Task<ApiResult<bool>> ChangePasswordAsync(int userId, ChangePasswordRequest request);
    }
}
