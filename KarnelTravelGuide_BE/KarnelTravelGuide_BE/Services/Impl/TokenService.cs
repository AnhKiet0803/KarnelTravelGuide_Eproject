using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Security.Cryptography;
using System.Text;
using Microsoft.IdentityModel.Tokens;
using KarnelTravelGuide_BE.Entities;

namespace KarnelTravelGuide_BE.Services.Impl
{
    public class TokenService : ITokenService
    {
        private readonly IConfiguration _configuration;

        public TokenService(IConfiguration configuration)
        {
            _configuration = configuration;
        }

        public (string Token, DateTime ExpiresAt) CreateToken(User user)
        {
            var expirationMinutes = int.TryParse(_configuration["Jwt:ExpirationMinutes"], out var mins) ? mins : 60;
            var expiresAt = DateTime.UtcNow.AddMinutes(expirationMinutes);

            var claims = new List<Claim>
            {
                new(ClaimTypes.NameIdentifier, user.UserId.ToString()),
                new(ClaimTypes.Name, user.Username),
                new("FullName", user.FullName),
                new(ClaimTypes.Email, user.Email),
                new(ClaimTypes.Role, user.Role),
                new(JwtRegisteredClaimNames.Jti, Guid.NewGuid().ToString())
            };

            var key = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(_configuration["Jwt:Key"]!));
            var credentials = new SigningCredentials(key, SecurityAlgorithms.HmacSha256);

            var jwtToken = new JwtSecurityToken(
                issuer: _configuration["Jwt:Issuer"],
                audience: _configuration["Jwt:Audience"],
                claims: claims,
                expires: expiresAt,
                signingCredentials: credentials
            );

            var token = new JwtSecurityTokenHandler().WriteToken(jwtToken);
            return (token, expiresAt);
        }

        // ---------------- Password reset tokens ----------------
        // Signed with a key derived from Jwt:Key (different from the access-token key) and a
        // separate audience, so a reset token can never be used as a bearer access token.
        private const string ResetPurpose = "password-reset";
        private const string StampClaim = "pwd_stamp";
        private const int ResetTokenMinutes = 30;

        private SymmetricSecurityKey GetResetSigningKey()
        {
            var baseKey = _configuration["Jwt:Key"]!;
            using var sha = SHA256.Create();
            var derived = sha.ComputeHash(Encoding.UTF8.GetBytes(baseKey + "|" + ResetPurpose));
            return new SymmetricSecurityKey(derived);
        }

        private string ResetAudience => (_configuration["Jwt:Audience"] ?? "karnel") + ":" + ResetPurpose;

        private static string ComputeStamp(User user)
        {
            using var sha = SHA256.Create();
            var hash = sha.ComputeHash(Encoding.UTF8.GetBytes(user.UserId + "|" + user.PasswordHash));
            return Convert.ToHexString(hash, 0, 16);
        }

        public (string Token, DateTime ExpiresAt) CreatePasswordResetToken(User user)
        {
            var expiresAt = DateTime.UtcNow.AddMinutes(ResetTokenMinutes);
            var claims = new List<Claim>
            {
                new(JwtRegisteredClaimNames.Sub, user.UserId.ToString()),
                new(StampClaim, ComputeStamp(user)),
                new(JwtRegisteredClaimNames.Jti, Guid.NewGuid().ToString())
            };

            var jwtToken = new JwtSecurityToken(
                issuer: _configuration["Jwt:Issuer"],
                audience: ResetAudience,
                claims: claims,
                expires: expiresAt,
                signingCredentials: new SigningCredentials(GetResetSigningKey(), SecurityAlgorithms.HmacSha256)
            );

            return (new JwtSecurityTokenHandler().WriteToken(jwtToken), expiresAt);
        }

        private ClaimsPrincipal? ValidateResetToken(string token)
        {
            if (string.IsNullOrWhiteSpace(token)) return null;

            var handler = new JwtSecurityTokenHandler { MapInboundClaims = false };
            try
            {
                return handler.ValidateToken(token.Trim(), new TokenValidationParameters
                {
                    ValidateIssuer = true,
                    ValidIssuer = _configuration["Jwt:Issuer"],
                    ValidateAudience = true,
                    ValidAudience = ResetAudience,
                    ValidateLifetime = true,
                    ValidateIssuerSigningKey = true,
                    IssuerSigningKey = GetResetSigningKey(),
                    ClockSkew = TimeSpan.Zero
                }, out _);
            }
            catch (Exception)
            {
                return null;
            }
        }

        public int? GetUserIdFromPasswordResetToken(string token)
        {
            var principal = ValidateResetToken(token);
            var sub = principal?.FindFirst(JwtRegisteredClaimNames.Sub)?.Value;
            return int.TryParse(sub, out var id) ? id : null;
        }

        public bool IsPasswordResetTokenCurrent(string token, User user)
        {
            var principal = ValidateResetToken(token);
            var stamp = principal?.FindFirst(StampClaim)?.Value;
            return stamp != null && string.Equals(stamp, ComputeStamp(user), StringComparison.Ordinal);
        }
    }
}
