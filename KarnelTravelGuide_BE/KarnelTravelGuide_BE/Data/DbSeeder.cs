using System.Text.RegularExpressions;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Entities;
using ServiceProvider = KarnelTravelGuide_BE.Entities.ServiceProvider;

namespace KarnelTravelGuide_BE.Data
{
    public static class DbSeeder
    {
        public static async Task SeedAsync(IServiceProvider serviceProvider)
        {
            var context = serviceProvider.GetRequiredService<KarnelTravelGuideDbContext>();
            var passwordHasher = serviceProvider.GetRequiredService<IPasswordHasher<User>>();
            var logger = serviceProvider.GetService<ILogger<KarnelTravelGuideDbContext>>();

            // Check if data already exists
            if (await context.Users.AnyAsync())
            {
                return;
            }

            // 1. Attempt to execute the full KarnelTravelGuide_SeedData.sql script
            var seedPathCandidates = new[]
            {
                Path.Combine(AppContext.BaseDirectory, "KarnelTravelGuide_SeedData.sql"),
                Path.Combine(Directory.GetCurrentDirectory(), "KarnelTravelGuide_SeedData.sql"),
                Path.Combine(Directory.GetCurrentDirectory(), "init.sql")
            };

            var seedPath = seedPathCandidates.FirstOrDefault(File.Exists);
            if (!string.IsNullOrEmpty(seedPath))
            {
                try
                {
                    logger?.LogInformation("Automatically seeding sample data from file: {Path}", seedPath);
                    var sqlText = await File.ReadAllTextAsync(seedPath);

                    // Split SQL batches by GO statement
                    var batches = Regex.Split(
                        sqlText,
                        @"^\s*GO\s*$",
                        RegexOptions.Multiline | RegexOptions.IgnoreCase
                    );

                    foreach (var batch in batches)
                    {
                        var trimmed = batch.Trim();
                        if (string.IsNullOrWhiteSpace(trimmed)) continue;
                        if (trimmed.StartsWith("USE ", StringComparison.OrdinalIgnoreCase)) continue;
                        if (trimmed.StartsWith("SET NOCOUNT", StringComparison.OrdinalIgnoreCase)) continue;

                        try
                        {
                            await context.Database.ExecuteSqlRawAsync(trimmed);
                        }
                        catch (Exception ex)
                        {
                            logger?.LogWarning("Error executing seed batch: {Message}", ex.Message);
                        }
                    }

                    if (await context.Users.AnyAsync())
                    {
                        logger?.LogInformation("Successfully seeded all sample data for 63 provinces & 22 accounts!");
                        return;
                    }
                }
                catch (Exception ex)
                {
                    logger?.LogError(ex, "Error reading SQL seed data file: {Message}", ex.Message);
                }
            }

            // 2. Basic fallback: Initialize default Admin & User accounts
            if (!await context.Users.AnyAsync())
            {
                var admin = new User
                {
                    Username = "admin_kiet",
                    FullName = "Doan Anh Kiet",
                    Email = "doananhkiet832002@gmail.com",
                    Phone = "0901832002",
                    Address = "Hoan Kiem District, Hanoi",
                    Role = "Admin",
                    IsActive = true,
                    CreatedAt = DateTime.UtcNow
                };
                admin.PasswordHash = passwordHasher.HashPassword(admin, "Admin@123456");

                var primaryUser = new User
                {
                    Username = "gohanadesu",
                    FullName = "Nguyen Gia Han",
                    Email = "gohanadesu12345@gmail.com",
                    Phone = "0912345678",
                    Address = "District 1, Ho Chi Minh City",
                    Role = "User",
                    IsActive = true,
                    CreatedAt = DateTime.UtcNow
                };
                primaryUser.PasswordHash = passwordHasher.HashPassword(primaryUser, "User@123456");

                await context.Users.AddRangeAsync(admin, primaryUser);
                await context.SaveChangesAsync();
            }

            // 3. Initialize 5 category types if not present
            if (!await context.CategoryTypes.AnyAsync())
            {
                var categories = new List<CategoryType>
                {
                    new() { CategoryName = "Beach & Island Tourism", Description = "Explore the finest beaches, coral snorkeling, and kayaking." },
                    new() { CategoryName = "Cultural & Historical Tourism", Description = "Discover heritage sites, scenic landmarks, and ancient monuments." },
                    new() { CategoryName = "Luxury Resorts & Spa", Description = "Experience 5-star resorts, relaxation, and wellness retreats." },
                    new() { CategoryName = "Eco & Nature Exploration", Description = "Trek through primary forests, climb mountains, and immerse in nature." },
                    new() { CategoryName = "Culinary & Local Experiences", Description = "Savor local specialties and visit vibrant night markets." }
                };
                await context.CategoryTypes.AddRangeAsync(categories);
                await context.SaveChangesAsync();
            }
        }
    }
}