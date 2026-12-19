using System.Security.Claims;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using KarnelTravelGuide_BE.DTOs.Auth;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Services;

namespace KarnelTravelGuide_BE.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class AuthController : ControllerBase
    {
        private readonly IAuthService _authService;

        public AuthController(IAuthService authService)
        {
            _authService = authService;
        }

        [HttpPost("register")]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<AuthResponse>>> Register([FromBody] RegisterRequest request)
        {
            var result = await _authService.RegisterAsync(request);
            if (!result.IsSuccess)
            {
                return BadRequest(result);
            }
            return Ok(result);
        }

        [HttpPost("login")]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<AuthResponse>>> Login([FromBody] LoginRequest request)
        {
            var result = await _authService.LoginAsync(request);
            if (!result.IsSuccess)
            {
                return BadRequest(result);
            }
            return Ok(result);
        }

        [HttpGet("me")]
        [Authorize]
        public async Task<ActionResult<ApiResult<UserResponse>>> GetProfile()
        {
            var userIdStr = User.FindFirstValue(ClaimTypes.NameIdentifier);
            if (!int.TryParse(userIdStr, out var userId))
            {
                return Unauthorized(ApiResult<UserResponse>.Failure("UNAUTHORIZED", "Unable to identify user."));
            }

            var result = await _authService.GetProfileAsync(userId);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }

        [HttpPut("profile")]
        [Authorize]
        public async Task<ActionResult<ApiResult<UserResponse>>> UpdateProfile([FromBody] UpdateProfileRequest request)
        {
            var userIdStr = User.FindFirstValue(ClaimTypes.NameIdentifier);
            if (!int.TryParse(userIdStr, out var userId))
            {
                return Unauthorized(ApiResult<UserResponse>.Failure("UNAUTHORIZED", "Unable to identify user."));
            }

            var result = await _authService.UpdateProfileAsync(userId, request);
            if (!result.IsSuccess)
            {
                return BadRequest(result);
            }
            return Ok(result);
        }

        [HttpPost("change-password")]
        [Authorize]
        public async Task<ActionResult<ApiResult<bool>>> ChangePassword([FromBody] ChangePasswordRequest request)
        {
            var userIdStr = User.FindFirstValue(ClaimTypes.NameIdentifier);
            if (!int.TryParse(userIdStr, out var userId))
            {
                return Unauthorized(ApiResult<bool>.Failure("UNAUTHORIZED", "Unable to identify user."));
            }

            var result = await _authService.ChangePasswordAsync(userId, request);
            if (!result.IsSuccess)
            {
                return BadRequest(result);
            }
            return Ok(result);
        }
        [HttpPost("logout")]
        [AllowAnonymous]
        public ActionResult<ApiResult<bool>> Logout()
        {
            // JWT access tokens are stateless: the client discards its token. This endpoint exists so
            // Web/Mobile clients get a consistent success response (no server-side session to clear).
            return Ok(ApiResult<bool>.Success(true, "Logged out successfully."));
        }

        [HttpPost("forgot-password")]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<bool>>> ForgotPassword([FromBody] ForgotPasswordRequest request)
        {
            var result = await _authService.ForgotPasswordAsync(request);
            return Ok(result);
        }

        [HttpPost("reset-password")]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<bool>>> ResetPassword([FromBody] ResetPasswordRequest request)
        {
            var result = await _authService.ResetPasswordAsync(request);
            if (!result.IsSuccess)
            {
                return BadRequest(result);
            }
            return Ok(result);
        }

        [HttpGet("users")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<PagedResult<UserResponse>>>> GetUsers([FromQuery] UserQueryParameters parameters)
        {
            var result = await _authService.GetUsersAsync(parameters);
            return Ok(result);
        }

        [HttpPut("users/{id:int}/status")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<UserResponse>>> UpdateUserStatus(int id, [FromBody] UpdateUserStatusRequest request)
        {
            var userIdStr = User.FindFirstValue(ClaimTypes.NameIdentifier);
            if (!int.TryParse(userIdStr, out var currentUserId))
            {
                return Unauthorized(ApiResult<UserResponse>.Failure("UNAUTHORIZED", "Unable to identify user."));
            }

            var result = await _authService.UpdateUserStatusAsync(currentUserId, id, request.IsActive);
            if (!result.IsSuccess)
            {
                return result.ErrorCode == "USER_NOT_FOUND" ? NotFound(result) : BadRequest(result);
            }
            return Ok(result);
        }
    }
}
