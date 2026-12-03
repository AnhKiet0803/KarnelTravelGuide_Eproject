using System.Security.Claims;

namespace KarnelTravelGuide_BE.Extensions
{
    public static class ClaimsExtensions
    {
        // null = guest user. CustomerId is always extracted from the JWT token, never from request body/query.
        public static int? GetCustomerId(this ClaimsPrincipal user) =>
            int.TryParse(user.FindFirstValue(ClaimTypes.NameIdentifier), out var id) ? id : null;
    }
}
