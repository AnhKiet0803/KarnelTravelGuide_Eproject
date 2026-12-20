using AutoMapper;
using Microsoft.AspNetCore.Identity;
using System.Net;
using KarnelTravelGuide_BE.DTOs.Auth;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Repositories;

namespace KarnelTravelGuide_BE.Services.Impl
{
    public class AuthService : IAuthService
    {
        private readonly IUserRepository _userRepository;
        private readonly IPasswordHasher<User> _passwordHasher;
        private readonly ITokenService _tokenService;
        private readonly IMapper _mapper;
        private readonly ILogger<AuthService> _logger;
        private readonly IEmailService _emailService;
        private readonly IConfiguration _configuration;
        private readonly IWebHostEnvironment _environment;
        private readonly ISystemLogService _systemLogService;

        public AuthService(
            IUserRepository userRepository,
            IPasswordHasher<User> passwordHasher,
            ITokenService tokenService,
            IMapper mapper,
            ILogger<AuthService> logger,
            IEmailService emailService,
            IConfiguration configuration,
            IWebHostEnvironment environment,
            ISystemLogService systemLogService)
        {
            _systemLogService = systemLogService;
            _emailService = emailService;
            _configuration = configuration;
            _environment = environment;
            _userRepository = userRepository;
            _passwordHasher = passwordHasher;
            _tokenService = tokenService;
            _mapper = mapper;
            _logger = logger;
        }

        public async Task<ApiResult<AuthResponse>> RegisterAsync(RegisterRequest request)
        {
            var existingByEmail = await _userRepository.FindByEmailAsync(request.Email);
            if (existingByEmail != null)
            {
                return ApiResult<AuthResponse>.Failure("EMAIL_ALREADY_EXISTS", "Email already exists in the system.");
            }

            var existingByUsername = await _userRepository.FindByUsernameAsync(request.Username);
            if (existingByUsername != null)
            {
                return ApiResult<AuthResponse>.Failure("USERNAME_ALREADY_EXISTS", "Username already exists in the system.");
            }

            var user = new User
            {
                Username = request.Username.Trim(),
                Email = request.Email.Trim().ToLowerInvariant(),
                FullName = request.FullName.Trim(),
                Phone = request.Phone?.Trim(),
                Address = request.Address?.Trim(),
                Role = "User",
                IsActive = true,
                CreatedAt = DateTime.UtcNow
            };

            user.PasswordHash = _passwordHasher.HashPassword(user, request.Password);

            await _userRepository.AddAsync(user);
            await _userRepository.SaveChangesAsync();

            _logger.LogInformation("User {Username} registered successfully.", user.Username);
            await _systemLogService.LogAsync(SystemLogActions.UserRegister, $"New account registered: {user.Username}.", user.UserId);

            var (token, expiresAt) = _tokenService.CreateToken(user);
            var response = new AuthResponse
            {
                UserId = user.UserId,
                Username = user.Username,
                FullName = user.FullName,
                Email = user.Email,
                Role = user.Role,
                AccessToken = token,
                ExpiresAt = expiresAt
            };

            return ApiResult<AuthResponse>.Success(response, "Account registered successfully.");
        }

        public async Task<ApiResult<AuthResponse>> LoginAsync(LoginRequest request)
        {
            var user = await _userRepository.FindByUsernameOrEmailAsync(request.UsernameOrEmail);
            if (user == null)
            {
                return ApiResult<AuthResponse>.Failure("INVALID_CREDENTIALS", "Invalid username or password.");
            }

            if (!user.IsActive)
            {
                await _systemLogService.LogAsync(SystemLogActions.UserLoginFailed, $"Login refused for locked account {user.Username}.", user.UserId);
                return ApiResult<AuthResponse>.Failure("ACCOUNT_LOCKED", "Your account has been locked.");
            }

            var verifyResult = _passwordHasher.VerifyHashedPassword(user, user.PasswordHash, request.Password);
            if (verifyResult == PasswordVerificationResult.Failed)
            {
                await _systemLogService.LogAsync(SystemLogActions.UserLoginFailed, $"Wrong password for {user.Username}.", user.UserId);
                return ApiResult<AuthResponse>.Failure("INVALID_CREDENTIALS", "Invalid username or password.");
            }

            await _systemLogService.LogAsync(SystemLogActions.UserLogin, $"{user.Role} {user.Username} signed in.", user.UserId);

            var (token, expiresAt) = _tokenService.CreateToken(user);
            var response = new AuthResponse
            {
                UserId = user.UserId,
                Username = user.Username,
                FullName = user.FullName,
                Email = user.Email,
                Role = user.Role,
                AccessToken = token,
                ExpiresAt = expiresAt
            };

            return ApiResult<AuthResponse>.Success(response, "Login successful.");
        }

        public async Task<ApiResult<UserResponse>> GetProfileAsync(int userId)
        {
            var user = await _userRepository.GetByIdAsync(userId);
            if (user == null)
            {
                return ApiResult<UserResponse>.Failure("USER_NOT_FOUND", "User not found.");
            }

            var result = _mapper.Map<UserResponse>(user);
            return ApiResult<UserResponse>.Success(result);
        }

        public async Task<ApiResult<UserResponse>> UpdateProfileAsync(int userId, UpdateProfileRequest request)
        {
            var user = await _userRepository.GetByIdAsync(userId);
            if (user == null)
            {
                return ApiResult<UserResponse>.Failure("USER_NOT_FOUND", "User not found.");
            }

            user.FullName = request.FullName.Trim();
            user.Phone = request.Phone?.Trim();
            user.Address = request.Address?.Trim();
            if (!string.IsNullOrWhiteSpace(request.DeviceToken))
            {
                user.DeviceToken = request.DeviceToken.Trim();
            }

            _userRepository.Update(user);
            await _userRepository.SaveChangesAsync();

            var result = _mapper.Map<UserResponse>(user);
            return ApiResult<UserResponse>.Success(result, "Profile updated successfully.");
        }

        public async Task<ApiResult<bool>> ChangePasswordAsync(int userId, ChangePasswordRequest request)
        {
            var user = await _userRepository.GetByIdAsync(userId);
            if (user == null)
            {
                return ApiResult<bool>.Failure("USER_NOT_FOUND", "User not found.");
            }

            var verifyResult = _passwordHasher.VerifyHashedPassword(user, user.PasswordHash, request.OldPassword);
            if (verifyResult == PasswordVerificationResult.Failed)
            {
                return ApiResult<bool>.Failure("INVALID_OLD_PASSWORD", "Old password is incorrect.");
            }

            user.PasswordHash = _passwordHasher.HashPassword(user, request.NewPassword);
            _userRepository.Update(user);
            await _userRepository.SaveChangesAsync();

            await _systemLogService.LogAsync(SystemLogActions.PasswordChange, $"{user.Username} changed their password.", user.UserId);
            return ApiResult<bool>.Success(true, "Password changed successfully.");
        }

        // ---------------- Forgot / reset password ----------------

        public async Task<ApiResult<bool>> ForgotPasswordAsync(ForgotPasswordRequest request)
        {
            // Always answer the same way so the endpoint cannot be used to discover which emails exist.
            const string genericMessage = "If this email is registered, password reset instructions have been sent.";

            var user = await _userRepository.FindByEmailAsync(request.Email);
            if (user == null || !user.IsActive)
            {
                return ApiResult<bool>.Success(true, genericMessage);
            }

            var (token, expiresAt) = _tokenService.CreatePasswordResetToken(user);
            var frontendUrl = (_configuration["Frontend:BaseUrl"] ?? "http://localhost:5173").TrimEnd('/');
            var resetLink = $"{frontendUrl}/reset-password?token={Uri.EscapeDataString(token)}";

            var body = $@"<p>Hello {WebUtility.HtmlEncode(user.FullName)},</p>
<p>We received a request to reset the password of your Karnel Travel Guide account <b>{WebUtility.HtmlEncode(user.Username)}</b>.</p>
<p><a href=""{resetLink}"">Click here to set a new password</a>. The link expires in 30 minutes and can be used only once.</p>
<p>Using the mobile app? Copy this reset code into the Reset Password screen:</p>
<p style=""word-break:break-all;font-family:monospace"">{token}</p>
<p>If you did not request this, you can ignore this email.</p>";

            try
            {
                await _emailService.SendEmailAsync(user.Email, "Reset your Karnel Travel Guide password", body);
            }
            catch (Exception ex)
            {
                _logger.LogError(ex, "Could not send password reset email for user {UserId}.", user.UserId);
            }

            await _systemLogService.LogAsync(SystemLogActions.PasswordResetRequest, $"Password reset link requested for {user.Username}.", user.UserId);

            if (_environment.IsDevelopment())
            {
                // Local demo without SMTP: the link is printed to the backend console (never in Production).
                _logger.LogInformation("[DEV] Password reset link for user {Username} (expires {ExpiresAt:u}): {ResetLink}",
                    user.Username, expiresAt, resetLink);
            }

            return ApiResult<bool>.Success(true, genericMessage);
        }

        public async Task<ApiResult<bool>> ResetPasswordAsync(ResetPasswordRequest request)
        {
            const string invalidMessage = "The reset link is invalid or has expired. Please request a new one.";

            var userId = _tokenService.GetUserIdFromPasswordResetToken(request.Token);
            if (userId == null)
            {
                return ApiResult<bool>.Failure("INVALID_RESET_TOKEN", invalidMessage);
            }

            var user = await _userRepository.GetByIdAsync(userId.Value);
            if (user == null || !_tokenService.IsPasswordResetTokenCurrent(request.Token, user))
            {
                return ApiResult<bool>.Failure("INVALID_RESET_TOKEN", invalidMessage);
            }

            if (!user.IsActive)
            {
                return ApiResult<bool>.Failure("ACCOUNT_LOCKED", "Your account has been locked.");
            }

            user.PasswordHash = _passwordHasher.HashPassword(user, request.NewPassword);
            _userRepository.Update(user);
            await _userRepository.SaveChangesAsync();

            _logger.LogInformation("Password reset completed for user {UserId}.", user.UserId);
            await _systemLogService.LogAsync(SystemLogActions.PasswordReset, $"{user.Username} reset their password via email link.", user.UserId);
            return ApiResult<bool>.Success(true, "Password reset successfully. You can now sign in with your new password.");
        }

        // ---------------- Admin: user management ----------------

        public async Task<ApiResult<PagedResult<UserResponse>>> GetUsersAsync(UserQueryParameters parameters)
        {
            var keyword = string.IsNullOrWhiteSpace(parameters.Keyword) ? parameters.Search : parameters.Keyword;
            var (items, total) = await _userRepository.GetPagedAsync(
                keyword, parameters.Role, parameters.IsActive, parameters.Page, parameters.PageSize);

            var mapped = _mapper.Map<List<UserResponse>>(items);
            return ApiResult<PagedResult<UserResponse>>.Success(
                new PagedResult<UserResponse>(mapped, total, parameters.Page, parameters.PageSize));
        }

        public async Task<ApiResult<UserResponse>> UpdateUserStatusAsync(int currentUserId, int targetUserId, bool isActive)
        {
            if (currentUserId == targetUserId && !isActive)
            {
                return ApiResult<UserResponse>.Failure("CANNOT_LOCK_SELF", "You cannot lock your own account.");
            }

            var user = await _userRepository.GetByIdAsync(targetUserId);
            if (user == null)
            {
                return ApiResult<UserResponse>.Failure("USER_NOT_FOUND", "User not found.");
            }

            user.IsActive = isActive;
            _userRepository.Update(user);
            await _userRepository.SaveChangesAsync();

            _logger.LogInformation("Admin {AdminId} set user {UserId} active={IsActive}.", currentUserId, targetUserId, isActive);
            await _systemLogService.LogAsync(
                isActive ? SystemLogActions.UserUnlock : SystemLogActions.UserLock,
                $"Account {user.Username} (#{user.UserId}) was {(isActive ? "unlocked" : "locked")} by admin #{currentUserId}.",
                currentUserId);
            return ApiResult<UserResponse>.Success(_mapper.Map<UserResponse>(user),
                isActive ? "Account unlocked successfully." : "Account locked successfully.");
        }
    }
}
