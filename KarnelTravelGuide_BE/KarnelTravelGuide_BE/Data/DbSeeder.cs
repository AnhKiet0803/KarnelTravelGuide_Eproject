using System.ComponentModel.DataAnnotations;
using System.Text.Json;
using System.Text.RegularExpressions;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Entities;

namespace KarnelTravelGuide_BE.Data
{
    /// <summary>
    /// Seeds a fresh database for local development:
    ///   1. User accounts from KarnelTravelGuideAccount.json (passwords hashed with IPasswordHasher).
    ///   2. Catalog data from KarnelTravelGuide_SeedData.sql (locations, spots, providers, tours...).
    /// Each step only runs when its target tables are empty, so re-running is safe.
    /// Users are seeded first because the SQL seed's Feedbacks rows reference user_id 2-4.
    /// </summary>
    public static class DbSeeder
    {
        private const string AccountFileName = "KarnelTravelGuideAccount.json";
        private const string SqlSeedFileName = "KarnelTravelGuide_SeedData.sql";

        public static async Task SeedAsync(IServiceProvider serviceProvider)
        {
            var context = serviceProvider.GetRequiredService<KarnelTravelGuideDbContext>();
            var passwordHasher = serviceProvider.GetRequiredService<IPasswordHasher<User>>();
            var logger = serviceProvider.GetService<ILogger<KarnelTravelGuideDbContext>>();

            await SeedUsersAsync(context, passwordHasher, logger);
            await SeedCatalogAsync(context, logger);
        }

        private static async Task SeedUsersAsync(
            KarnelTravelGuideDbContext context,
            IPasswordHasher<User> passwordHasher,
            ILogger? logger)
        {
            if (await context.Users.AnyAsync())
            {
                return;
            }

            var accountPath = FindSeedFile(AccountFileName);
            if (accountPath is null)
            {
                logger?.LogWarning("Seed file {File} not found; no user accounts were created.", AccountFileName);
                return;
            }

            List<SeedAccount>? accounts;
            try
            {
                await using var stream = File.OpenRead(accountPath);
                accounts = await JsonSerializer.DeserializeAsync<List<SeedAccount>>(
                    stream,
                    new JsonSerializerOptions { PropertyNameCaseInsensitive = true });
            }
            catch (Exception ex)
            {
                logger?.LogError(ex, "Could not read seed accounts from {Path}.", accountPath);
                return;
            }

            if (accounts is null || accounts.Count == 0)
            {
                logger?.LogWarning("Seed file {Path} contains no accounts.", accountPath);
                return;
            }

            var emailValidator = new EmailAddressAttribute();
            foreach (var account in accounts)
            {
                if (string.IsNullOrWhiteSpace(account.Username) || string.IsNullOrWhiteSpace(account.Password))
                {
                    logger?.LogWarning("Skipping seed account without username or password.");
                    continue;
                }

                var username = account.Username.Trim();
                var email = account.Email?.Trim() ?? string.Empty;

                // Placeholder values such as "EMAIL_CỦA_BẠN..." are not valid addresses and
                // would be mangled by the VARCHAR column; use a non-routable address instead.
                if (!emailValidator.IsValid(email) || email.Any(c => c > 127))
                {
                    var fallback = $"{username}@example.com";
                    logger?.LogWarning(
                        "Seed account {Username} has no valid email; using {Fallback}. Update it in {File} if needed.",
                        username, fallback, AccountFileName);
                    email = fallback;
                }

                var role = string.Equals(account.Role, "Admin", StringComparison.OrdinalIgnoreCase)
                    || (account.Role is null && string.Equals(username, "admin", StringComparison.OrdinalIgnoreCase))
                    ? "Admin"
                    : "User";

                var user = new User
                {
                    Username = username,
                    FullName = account.FullName?.Trim() ?? username,
                    Email = email,
                    Phone = account.Phone?.Trim(),
                    Address = account.Address?.Trim(),
                    Role = role,
                    IsActive = true,
                    CreatedAt = DateTime.Now
                };
                user.PasswordHash = passwordHasher.HashPassword(user, account.Password);

                // Save one at a time so identity values follow the file order
                // (the SQL seed's Feedbacks rows rely on user_id 2, 3, 4).
                context.Users.Add(user);
                await context.SaveChangesAsync();
            }

            logger?.LogInformation("Seeded {Count} user accounts from {Path}.", accounts.Count, accountPath);
        }

        private static async Task SeedCatalogAsync(KarnelTravelGuideDbContext context, ILogger? logger)
        {
            if (await context.Locations.AnyAsync())
            {
                return;
            }

            var seedPath = FindSeedFile(SqlSeedFileName);
            if (seedPath is null)
            {
                logger?.LogWarning("Seed file {File} not found; catalog data was not seeded.", SqlSeedFileName);
                return;
            }

            logger?.LogInformation("Seeding catalog data from {Path}.", seedPath);
            var sqlText = await File.ReadAllTextAsync(seedPath);
            var batches = Regex.Split(sqlText, @"^\s*GO\s*$", RegexOptions.Multiline | RegexOptions.IgnoreCase);

            var failed = 0;
            foreach (var batch in batches)
            {
                var trimmed = batch.Trim();
                // Ignore leading "-- comment" lines so a header comment does not hide a USE statement.
                var code = Regex.Replace(trimmed, @"\A(?:\s*--[^\n]*\n)*", string.Empty).Trim();
                if (string.IsNullOrWhiteSpace(code)) continue;
                // The connection string already selects the database; never switch to another one.
                if (code.StartsWith("USE ", StringComparison.OrdinalIgnoreCase)) continue;
                if (code.StartsWith("SET NOCOUNT", StringComparison.OrdinalIgnoreCase)) continue;

                try
                {
                    await context.Database.ExecuteSqlRawAsync(trimmed);
                }
                catch (Exception ex)
                {
                    failed++;
                    logger?.LogError("Seed batch failed: {Message}", ex.Message);
                }
            }

            if (failed == 0)
            {
                logger?.LogInformation("Catalog seed data loaded successfully.");
            }
            else
            {
                logger?.LogWarning("Catalog seed finished with {Failed} failed batch(es).", failed);
            }
        }

        /// <summary>
        /// Seed files live in the KarnelTravelGuide_BE folder, one level above the project.
        /// </summary>
        private static string? FindSeedFile(string fileName)
        {
            var currentDirectory = Directory.GetCurrentDirectory();
            var candidates = new[]
            {
                Path.Combine(AppContext.BaseDirectory, fileName),
                Path.Combine(currentDirectory, fileName),
                Path.Combine(Directory.GetParent(currentDirectory)?.FullName ?? currentDirectory, fileName)
            };

            return candidates.FirstOrDefault(File.Exists);
        }

        private sealed class SeedAccount
        {
            public string? Username { get; set; }
            public string? Email { get; set; }
            public string? Password { get; set; }
            public string? FullName { get; set; }
            public string? Phone { get; set; }
            public string? Address { get; set; }
            public string? Role { get; set; }
        }
    }
}
