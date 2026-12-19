using KarnelTravelGuide_BE.Entities;

namespace KarnelTravelGuide_BE.Services
{
    public interface ITokenService
    {
        (string Token, DateTime ExpiresAt) CreateToken(User user);

        /// <summary>
        /// Creates a short-lived, single-use password reset token. The token is bound to the
        /// user's current password hash, so it stops working once the password changes.
        /// </summary>
        (string Token, DateTime ExpiresAt) CreatePasswordResetToken(User user);

        /// <summary>Returns the user id from a valid reset token, or null when invalid/expired.</summary>
        int? GetUserIdFromPasswordResetToken(string token);

        /// <summary>Checks that the token was issued for the user's current password hash.</summary>
        bool IsPasswordResetTokenCurrent(string token, User user);
    }
}
