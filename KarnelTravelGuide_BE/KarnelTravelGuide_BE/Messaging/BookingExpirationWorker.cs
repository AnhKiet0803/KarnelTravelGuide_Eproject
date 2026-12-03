using KarnelTravelGuide_BE.Services;

namespace KarnelTravelGuide_BE.Messaging
{
    public class BookingExpirationWorker : BackgroundService
    {
        private readonly IServiceProvider _serviceProvider;
        private readonly ILogger<BookingExpirationWorker> _logger;

        public BookingExpirationWorker(
            IServiceProvider serviceProvider,
            ILogger<BookingExpirationWorker> logger)
        {
            _serviceProvider = serviceProvider;
            _logger = logger;
        }

        protected override async Task ExecuteAsync(CancellationToken stoppingToken)
        {
            _logger.LogInformation("BookingExpirationWorker started: Automatically checking and releasing bookings held for over 5 minutes.");

            while (!stoppingToken.IsCancellationRequested)
            {
                try
                {
                    using var scope = _serviceProvider.CreateScope();
                    var bookingService = scope.ServiceProvider.GetRequiredService<IBookingService>();
                    await bookingService.ReleaseExpiredBookingsAsync();
                }
                catch (Exception ex)
                {
                    _logger.LogError(ex, "An error occurred in BookingExpirationWorker.");
                }

                // Check every 30 seconds
                await Task.Delay(TimeSpan.FromSeconds(30), stoppingToken);
            }

            _logger.LogInformation("BookingExpirationWorker is stopping.");
        }
    }
}