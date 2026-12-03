using System.Net;
using System.Net.Mail;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.Repositories;

namespace KarnelTravelGuide_BE.Services.Impl
{
    public class EmailService : IEmailService
    {
        private readonly IConfiguration _configuration;
        private readonly IEmailLogRepository _emailLogRepository;
        private readonly KarnelTravelGuideDbContext _context;
        private readonly ILogger<EmailService> _logger;

        public EmailService(
            IConfiguration configuration,
            IEmailLogRepository emailLogRepository,
            KarnelTravelGuideDbContext context,
            ILogger<EmailService> logger)
        {
            _configuration = configuration;
            _emailLogRepository = emailLogRepository;
            _context = context;
            _logger = logger;
        }

        public async Task SendEmailAsync(string recipientEmail, string subject, string htmlBody)
        {
            var host = _configuration["Email:SmtpHost"];
            var portStr = _configuration["Email:SmtpPort"];
            var user = _configuration["Email:Username"];
            var pass = _configuration["Email:Password"];
            var senderEmail = _configuration["Email:SenderEmail"] ?? user;
            var senderName = _configuration["Email:SenderName"] ?? "Karnel Travel Guide";

            if (string.IsNullOrWhiteSpace(host) || string.IsNullOrWhiteSpace(portStr) || string.IsNullOrWhiteSpace(user))
            {
                _logger.LogWarning("SMTP is not fully configured. Skipping actual email delivery to {Email}.", recipientEmail);
                return;
            }

            int.TryParse(portStr, out var port);
            bool.TryParse(_configuration["Email:UseSsl"], out var useSsl);

            using var message = new MailMessage
            {
                From = new MailAddress(senderEmail!, senderName),
                Subject = subject,
                Body = htmlBody,
                IsBodyHtml = true
            };
            message.To.Add(recipientEmail.Trim());

            using var client = new SmtpClient(host, port)
            {
                EnableSsl = useSsl,
                UseDefaultCredentials = false,
                Credentials = new NetworkCredential(user, pass)
            };

            await client.SendMailAsync(message);
            _logger.LogInformation("Email sent successfully to {Email}. Subject: {Subject}", recipientEmail, subject);
        }

        public async Task<int> ProcessPendingEmailQueueAsync()
        {
            var pendingEmails = await _emailLogRepository.GetPendingEmailsAsync(30);
            if (!pendingEmails.Any()) return 0;

            int sentCount = 0;
            foreach (var log in pendingEmails)
            {
                try
                {
                    await SendEmailAsync(log.RecipientEmail, log.Subject, log.BodyContent);
                    log.SendStatus = "SENT";
                    log.SentAt = DateTime.UtcNow;
                    log.ErrorMessage = null;
                    sentCount++;
                }
                catch (Exception ex)
                {
                    _logger.LogError(ex, "Error occurred while sending email ID {Id} to {Email}", log.EmailLogId, log.RecipientEmail);
                    log.SendStatus = "FAILED";
                    log.ErrorMessage = ex.Message;
                }
            }

            await _context.SaveChangesAsync();
            return sentCount;
        }
    }
}