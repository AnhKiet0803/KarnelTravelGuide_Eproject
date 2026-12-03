using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Repositories;
using KarnelTravelGuide_BE.Services;

namespace KarnelTravelGuide_BE.Messaging
{
    public class DepartureReminderWorker : BackgroundService
    {
        private readonly IServiceProvider _serviceProvider;
        private readonly ILogger<DepartureReminderWorker> _logger;

        public DepartureReminderWorker(
            IServiceProvider serviceProvider,
            ILogger<DepartureReminderWorker> logger)
        {
            _serviceProvider = serviceProvider;
            _logger = logger;
        }

        protected override async Task ExecuteAsync(CancellationToken stoppingToken)
        {
            _logger.LogInformation("DepartureReminderWorker started: Automatically scanning and sending 1-day pre-departure reminder emails/notifications.");

            while (!stoppingToken.IsCancellationRequested)
            {
                try
                {
                    using var scope = _serviceProvider.CreateScope();
                    var context = scope.ServiceProvider.GetRequiredService<KarnelTravelGuideDbContext>();
                    var bookingRepo = scope.ServiceProvider.GetRequiredService<IBookingRepository>();
                    var emailService = scope.ServiceProvider.GetRequiredService<IEmailService>();

                    // 1. Queue Departure Reminder Emails & Notifications
                    try
                    {
                        await context.Database.ExecuteSqlRawAsync("EXEC sp_QueueDepartureReminderEmails", stoppingToken);
                    }
                    catch
                    {
                        // Fallback EF Core logic
                        var tomorrow = DateOnly.FromDateTime(DateTime.UtcNow.AddDays(1));
                        var reminderBookings = await bookingRepo.GetBookingsNeedingDepartureReminderAsync(tomorrow);

                        if (reminderBookings.Any())
                        {
                            foreach (var b in reminderBookings)
                            {
                                // Queue email log
                                await context.EmailLogs.AddAsync(new EmailLog
                                {
                                    BookingId = b.BookingId,
                                    UserId = b.UserId,
                                    EmailType = "DEPARTURE_REMINDER",
                                    RecipientEmail = b.CustomerEmail,
                                    Subject = $"[Karnel Travel] Departure Reminder for Tomorrow - Booking {b.BookingCode}",
                                    BodyContent = $"<p>Hello <b>{b.CustomerName}</b>,</p><p>There is only <b>1 day left</b> ({b.ServiceStartDate:dd/MM/yyyy}) until your trip under booking code <b>{b.BookingCode}</b> officially begins.</p><p>Please prepare all necessary identification documents and arrive at the meeting point at least 30 minutes before departure.</p><p>We wish you a wonderful and memorable journey!</p>",
                                    SendStatus = "PENDING",
                                    CreatedAt = DateTime.UtcNow
                                }, stoppingToken);

                                // Add in-app notification
                                if (b.UserId.HasValue)
                                {
                                    await context.Notifications.AddAsync(new Notification
                                    {
                                        UserId = b.UserId.Value,
                                        Title = $"Departure Reminder for Tomorrow ({b.ServiceStartDate:dd/MM/yyyy})",
                                        Message = $"Your trip for booking {b.BookingCode} departs tomorrow. Please double-check your luggage and pickup point!",
                                        NotificationType = "DEPARTURE_REMINDER",
                                        ReferenceId = b.BookingCode,
                                        CreatedAt = DateTime.UtcNow
                                    }, stoppingToken);
                                }

                                b.ReminderSent = true;
                            }
                            await context.SaveChangesAsync(stoppingToken);
                        }
                    }

                    // 2. Dispatch pending emails in queue
                    await emailService.ProcessPendingEmailQueueAsync();
                }
                catch (Exception ex)
                {
                    _logger.LogError(ex, "An error occurred in DepartureReminderWorker.");
                }

                // Check every 5 minutes
                await Task.Delay(TimeSpan.FromMinutes(5), stoppingToken);
            }

            _logger.LogInformation("DepartureReminderWorker is stopping.");
        }
    }
}