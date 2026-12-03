using AutoMapper;
using Microsoft.AspNetCore.Identity;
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

        public AuthService(
            IUserRepository userRepository,
            IPasswordHasher<User> passwordHasher,
            ITokenService tokenService,
            IMapper mapper,
            ILogger<AuthService> logger)
        {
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
                return ApiResult<AuthResponse>.Failure("ACCOUNT_LOCKED", "Your account has been locked.");
            }

            var verifyResult = _passwordHasher.VerifyHashedPassword(user, user.PasswordHash, request.Password);
            if (verifyResult == PasswordVerificationResult.Failed)
            {
                return ApiResult<AuthResponse>.Failure("INVALID_CREDENTIALS", "Invalid username or password.");
            }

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

            return ApiResult<bool>.Success(true, "Password changed successfully.");
        }
    }
}