using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.DTOs.Booking;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Repositories.Impl
{
    public class BookingRepository : BaseRepository<Booking>, IBookingRepository
    {
        public BookingRepository(KarnelTravelGuideDbContext context) : base(context)
        {
        }

        public async Task<Booking?> GetByBookingCodeAsync(string bookingCode)
        {
            var normalized = bookingCode.Trim().ToUpper();
            return await DbSet
                .Include(b => b.User)
                .Include(b => b.Promotion)
                .Include(b => b.Payments)
                .Include(b => b.BookingDetails)
                    .ThenInclude(d => d.Departure)
                        .ThenInclude(dep => dep!.Tour)
                .Include(b => b.BookingDetails)
                    .ThenInclude(d => d.Schedule)
                        .ThenInclude(s => s!.Route)
                            .ThenInclude(r => r!.DepartureLocation)
                .Include(b => b.BookingDetails)
                    .ThenInclude(d => d.Schedule)
                        .ThenInclude(s => s!.Route)
                            .ThenInclude(r => r!.DestinationLocation)
                .Include(b => b.BookingDetails)
                    .ThenInclude(d => d.ServiceItem)
                        .ThenInclude(si => si!.Provider)
                .FirstOrDefaultAsync(b => b.BookingCode.ToUpper() == normalized);
        }

        public async Task<PagedResult<Booking>> GetBookingsPagedAsync(BookingQueryParameters parameters, int? userId = null)
        {
            var query = DbSet
                .Include(b => b.Promotion)
                .Include(b => b.BookingDetails)
                .Include(b => b.Payments)
                .AsNoTracking();

            if (userId.HasValue)
            {
                query = query.Where(b => b.UserId == userId.Value);
            }

            if (!string.IsNullOrWhiteSpace(parameters.BookingStatus))
            {
                query = query.Where(b => b.BookingStatus == parameters.BookingStatus.Trim());
            }

            if (!string.IsNullOrWhiteSpace(parameters.PaymentStatus))
            {
                query = query.Where(b => b.PaymentStatus == parameters.PaymentStatus.Trim());
            }

            if (!string.IsNullOrWhiteSpace(parameters.BookingType))
            {
                query = query.Where(b => b.BookingType == parameters.BookingType.Trim());
            }

            if (parameters.ServiceStartDate.HasValue)
            {
                query = query.Where(b => b.ServiceStartDate == parameters.ServiceStartDate.Value);
            }

            if (!string.IsNullOrWhiteSpace(parameters.Keyword))
            {
                var kw = parameters.Keyword.Trim().ToLower();
                query = query.Where(b => b.BookingCode.ToLower().Contains(kw) ||
                                         b.CustomerName.ToLower().Contains(kw) ||
                                         b.CustomerEmail.ToLower().Contains(kw) ||
                                         b.CustomerPhone.ToLower().Contains(kw));
            }

            var totalItems = await query.CountAsync();

            query = parameters.SortDirection?.ToLower() == "desc"
                ? query.OrderByDescending(b => b.BookingId)
                : query.OrderBy(b => b.BookingId);

            var items = await query
                .Skip((parameters.Page - 1) * parameters.PageSize)
                .Take(parameters.PageSize)
                .ToListAsync();

            return new PagedResult<Booking>(items, totalItems, parameters.Page, parameters.PageSize);
        }

        public async Task<int> ReleaseExpiredBookingsAsync()
        {
            try
            {
                // Try executing stored procedure first
                return await Context.Database.ExecuteSqlRawAsync("EXEC sp_ReleaseExpiredBookings");
            }
            catch
            {
                // Fallback EF Core logic
                var now = DateTime.Now;
                var expiredBookings = await Context.Bookings
                    .Include(b => b.BookingDetails)
                    .Include(b => b.Payments)
                    .Where(b => (b.BookingStatus == "Temporary Hold" || b.BookingStatus == "Giữ chỗ tạm")
                                && (b.PaymentStatus == "Pending Payment" || b.PaymentStatus == "Chờ thanh toán")
                                && b.HoldExpiresAt != null
                                && b.HoldExpiresAt < now)
                    .ToListAsync();

                if (!expiredBookings.Any()) return 0;

                foreach (var b in expiredBookings)
                {
                    b.BookingStatus = "Cancelled";
                    b.PaymentStatus = "Payment Expired";

                    // Revert Tour departure slots
                    foreach (var detail in b.BookingDetails.Where(d => d.ServiceCategory == "TOUR" && d.DepartureId.HasValue))
                    {
                        var dep = await Context.TourDepartures.FindAsync(detail.DepartureId!.Value);
                        if (dep != null)
                        {
                            dep.BookedSlots = Math.Max(0, dep.BookedSlots - detail.Quantity);
                            if (dep.BookedSlots < dep.MaxSlots && dep.Status == "Sold Out")
                            {
                                dep.Status = "Available";
                            }
                        }
                    }

                    // Revert Vehicle schedule seats
                    foreach (var detail in b.BookingDetails.Where(d => d.ServiceCategory == "TRANSPORT_TICKET" && d.ScheduleId.HasValue))
                    {
                        var sched = await Context.Schedules.FindAsync(detail.ScheduleId!.Value);
                        if (sched != null)
                        {
                            sched.AvailableSeats += detail.Quantity;
                            if (sched.Status == "Sold Out")
                            {
                                sched.Status = "Available";
                            }
                        }
                    }

                    // Revert Promo slot
                    if (b.PromotionId.HasValue)
                    {
                        var promo = await Context.Promotions.FindAsync(b.PromotionId.Value);
                        if (promo != null)
                        {
                            promo.UsedSlots = Math.Max(0, promo.UsedSlots - 1);
                        }
                    }

                    // Revert pending payments
                    foreach (var p in b.Payments.Where(p => p.PaymentStatus == "PENDING"))
                    {
                        p.PaymentStatus = "EXPIRED";
                    }
                }

                return await Context.SaveChangesAsync();
            }
        }

        public async Task<bool> ConfirmPaymentSuccessAsync(string bookingCode, string transactionCode, string? gatewayResponse = null)
        {
            var booking = await GetByBookingCodeAsync(bookingCode);
            if (booking == null) return false;

            if (booking.PaymentStatus == "Paid" || booking.PaymentStatus == "Đã thanh toán")
            {
                return true;
            }

            // Ensure hold is still valid or re-activate if within grace window
            if (booking.BookingStatus != "Temporary Hold" && booking.BookingStatus != "Giữ chỗ tạm")
            {
                // If booking was just captured on PayPal, still honor the payment and restore status
                booking.BookingStatus = "Temporary Hold";
            }

            if (!booking.HoldExpiresAt.HasValue || booking.HoldExpiresAt.Value < DateTime.Now)
            {
                booking.HoldExpiresAt = DateTime.Now.AddMinutes(5);
                await Context.SaveChangesAsync();
            }

            try
            {
                // Try executing stored procedure
                await Context.Database.ExecuteSqlInterpolatedAsync(
                    $"EXEC sp_ConfirmPaymentSuccess @booking_code = {bookingCode}, @transaction_code = {transactionCode}, @gateway_response = {gatewayResponse}");
                return true;
            }
            catch
            {
                // Fallback EF Core logic
                booking = await GetByBookingCodeAsync(bookingCode);
                if (booking == null) return false;

                booking.PaymentStatus = "Paid";
                booking.BookingStatus = "Confirmed";
                booking.HoldExpiresAt = null;

                var payment = booking.Payments.FirstOrDefault(p => p.PaymentStatus == "PENDING");
                if (payment != null)
                {
                    payment.PaymentStatus = "SUCCESS";
                    payment.TransactionCode = transactionCode;
                    payment.PaidAt = DateTime.Now;
                    payment.GatewayResponse = gatewayResponse;
                }
                else
                {
                    booking.Payments.Add(new Payment
                    {
                        BookingId = booking.BookingId,
                        PaymentMethod = booking.PaymentMethod,
                        TransactionCode = transactionCode,
                        Amount = booking.TotalAmount,
                        Currency = "USD",
                        PaymentStatus = "SUCCESS",
                        ExpiredAt = DateTime.Now,
                        PaidAt = DateTime.Now,
                        GatewayResponse = gatewayResponse,
                        CreatedAt = DateTime.Now
                    });
                }

                // Add to EmailLogs queue
                var emailLog = new EmailLog
                {
                    BookingId = booking.BookingId,
                    UserId = booking.UserId,
                    EmailType = "PAYMENT_SUCCESS",
                    RecipientEmail = booking.CustomerEmail,
                    Subject = $"[Karnel Travel] Payment Confirmation - Booking {booking.BookingCode}",
                    BodyContent = $"<p>Hello <b>{booking.CustomerName}</b>,</p><p><b>Karnel Travel Guide</b> has received your payment of <b>${booking.TotalAmount:N2} USD</b> for booking <b>{booking.BookingCode}</b>.</p><p>Transaction ID: <b>{transactionCode}</b><br/>Departure / Service Start Date: <b>{booking.ServiceStartDate:dd/MM/yyyy}</b></p><p>Thank you for choosing Karnel Travel!</p>",
                    SendStatus = "PENDING",
                    CreatedAt = DateTime.Now
                };
                await Context.EmailLogs.AddAsync(emailLog);

                // Add in-app Notification if user is registered
                if (booking.UserId.HasValue)
                {
                    var notif = new Notification
                    {
                        UserId = booking.UserId.Value,
                        Title = $"Payment Successful for Booking {booking.BookingCode}",
                        Message = $"Your booking totaling ${booking.TotalAmount:N2} USD has been confirmed.",
                        NotificationType = "PAYMENT_SUCCESS",
                        ReferenceId = booking.BookingCode,
                        CreatedAt = DateTime.Now
                    };
                    await Context.Notifications.AddAsync(notif);
                }

                await Context.SaveChangesAsync();
                return true;
            }
        }

        public async Task<List<Booking>> GetBookingsNeedingDepartureReminderAsync(DateOnly tomorrow)
        {
            return await DbSet
                .Where(b => b.BookingStatus == "Confirmed"
                            && b.PaymentStatus == "Paid"
                            && b.ServiceStartDate == tomorrow
                            && !b.ReminderSent)
                .ToListAsync();
        }
    }
}