using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Services
{
    public interface IEmailService
    {
        Task SendEmailAsync(string recipientEmail, string subject, string htmlBody);
        Task<int> ProcessPendingEmailQueueAsync();
    }
}
