using System.Security.Cryptography;
using AutoMapper;
using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.DTOs.Booking;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Repositories;

namespace KarnelTravelGuide_BE.Services.Impl
{
    public class BookingService : IBookingService
    {
        private readonly IBookingRepository _bookingRepository;
        private readonly IPromotionRepository _promotionRepository;
        private readonly KarnelTravelGuideDbContext _context;
        private readonly IMapper _mapper;
        private readonly ILogger<BookingService> _logger;

        public BookingService(
            IBookingRepository bookingRepository,
            IPromotionRepository promotionRepository,
            KarnelTravelGuideDbContext context,
            IMapper mapper,
            ILogger<BookingService> logger)
        {
            _bookingRepository = bookingRepository;
            _promotionRepository = promotionRepository;
            _context = context;
            _mapper = mapper;
            _logger = logger;
        }

        public async Task<ApiResult<BookingResponse>> CreateBookingAsync(CreateBookingRequest request, int? userId = null)
        {
            // 1. Release any expired holds before evaluating capacity
            await _bookingRepository.ReleaseExpiredBookingsAsync();

            using var transaction = await _context.Database.BeginTransactionAsync();
            try
            {
                decimal subtotal = 0;
                var details = new List<BookingDetail>();

                // 2. Process each detail item and reserve slots
                foreach (var item in request.Details)
                {
                    decimal unitPrice = 0;

                    if (item.ServiceCategory == "TOUR")
                    {
                        if (!item.DepartureId.HasValue)
                        {
                            return ApiResult<BookingResponse>.Failure("MISSING_DEPARTURE", "Please select a tour departure schedule.");
                        }

                        var dep = await _context.TourDepartures
                            .Include(d => d.Tour)
                            .FirstOrDefaultAsync(d => d.DepartureId == item.DepartureId.Value);

                        if (dep == null || dep.Tour == null)
                        {
                            return ApiResult<BookingResponse>.Failure("DEPARTURE_NOT_FOUND", "Tour departure schedule not found.");
                        }

                        if (dep.DepartureDate < DateOnly.FromDateTime(DateTime.Now))
                        {
                            return ApiResult<BookingResponse>.Failure("DEPARTURE_EXPIRED", "This tour departure date has already passed.");
                        }

                        if (dep.BookedSlots + item.Quantity > dep.MaxSlots || dep.Status == "Sold Out" || dep.Status == "Hết chỗ")
                        {
                            return ApiResult<BookingResponse>.Failure("SLOTS_FULL", $"Only {dep.MaxSlots - dep.BookedSlots} slots remaining for this tour.");
                        }

                        unitPrice = dep.PriceOverride ?? dep.Tour.StandardPrice;
                        dep.BookedSlots += item.Quantity;
                        if (dep.BookedSlots >= dep.MaxSlots)
                        {
                            dep.Status = "Sold Out";
                        }
                        else if (dep.BookedSlots >= dep.MaxSlots * 0.8)
                        {
                            dep.Status = "Almost Full";
                        }
                    }
                    else if (item.ServiceCategory == "TRANSPORT_TICKET")
                    {
                        if (!item.ScheduleId.HasValue)
                        {
                            return ApiResult<BookingResponse>.Failure("MISSING_SCHEDULE", "Please select a transport schedule.");
                        }

                        var sched = await _context.Schedules.FindAsync(item.ScheduleId.Value);
                        if (sched == null)
                        {
                            return ApiResult<BookingResponse>.Failure("SCHEDULE_NOT_FOUND", "Transport schedule not found.");
                        }

                        var nowLocal = DateTime.Now;
                        var todayDate = DateOnly.FromDateTime(nowLocal);
                        if (sched.DepartureDate < todayDate ||
                            (sched.DepartureDate == todayDate && sched.DepartureTime < TimeOnly.FromDateTime(nowLocal)))
                        {
                            return ApiResult<BookingResponse>.Failure("SCHEDULE_EXPIRED", "This transport schedule has already departed.");
                        }

                        if (sched.AvailableSeats < item.Quantity || sched.Status == "Sold Out" || sched.Status == "Hết chỗ")
                        {
                            return ApiResult<BookingResponse>.Failure("SEATS_FULL", $"Only {sched.AvailableSeats} seats remaining for this trip.");
                        }

                        unitPrice = sched.TicketPrice;
                        sched.AvailableSeats -= item.Quantity;
                        if (sched.AvailableSeats <= 0)
                        {
                            sched.Status = "Sold Out";
                        }
                    }
                    else if (item.ServiceCategory == "HOTEL_ROOM")
                    {
                        if (!item.ServiceItemId.HasValue || !item.CheckInDate.HasValue || !item.CheckOutDate.HasValue)
                        {
                            return ApiResult<BookingResponse>.Failure("MISSING_HOTEL_INFO", "Please select a room and check-in/check-out dates.");
                        }

                        if (item.CheckInDate.Value < DateOnly.FromDateTime(DateTime.Now))
                        {
                            return ApiResult<BookingResponse>.Failure("PAST_CHECKIN_DATE", "Check-in date cannot be in the past.");
                        }

                        var room = await _context.ServiceItems.FindAsync(item.ServiceItemId.Value);
                        if (room == null)
                        {
                            return ApiResult<BookingResponse>.Failure("ROOM_NOT_FOUND", "Room type not found.");
                        }

                        // Check booked rooms in date range
                        var bookedRooms = await _context.BookingDetails
                            .Include(bd => bd.Booking)
                            .Where(bd => bd.ServiceCategory == "HOTEL_ROOM"
                                         && bd.ServiceItemId == item.ServiceItemId.Value
                                         && bd.Booking != null
                                         && bd.Booking.BookingStatus != "Cancelled"
                                         && bd.CheckInDate < item.CheckOutDate.Value
                                         && bd.CheckOutDate > item.CheckInDate.Value)
                            .SumAsync(bd => (int?)bd.Quantity) ?? 0;

                        if (room.TotalQuantity - bookedRooms < item.Quantity)
                        {
                            return ApiResult<BookingResponse>.Failure("ROOMS_FULL", "Not enough available rooms for the selected dates.");
                        }

                        unitPrice = room.BasePrice;
                    }
                    else
                    {
                        return ApiResult<BookingResponse>.Failure("INVALID_CATEGORY", "Invalid service category.");
                    }

                    var lineTotal = unitPrice * item.Quantity;
                    subtotal += lineTotal;

                    details.Add(new BookingDetail
                    {
                        ServiceCategory = item.ServiceCategory,
                        DepartureId = item.DepartureId,
                        ScheduleId = item.ScheduleId,
                        ServiceItemId = item.ServiceItemId,
                        CheckInDate = item.CheckInDate,
                        CheckOutDate = item.CheckOutDate,
                        Quantity = item.Quantity,
                        UnitPrice = unitPrice,
                        LineTotal = lineTotal
                    });
                }

                // 3. Process Promotion
                decimal discountAmount = 0;
                int? appliedPromotionId = null;

                if (!string.IsNullOrWhiteSpace(request.PromoCode))
                {
                    var promo = await _promotionRepository.GetByPromoCodeAsync(request.PromoCode);
                    if (promo != null)
                    {
                        appliedPromotionId = promo.PromotionId;
                        if (promo.DiscountType == "PERCENT")
                        {
                            discountAmount = Math.Round(subtotal * (promo.DiscountValue / 100m), 2);
                        }
                        else
                        {
                            discountAmount = Math.Min(subtotal, promo.DiscountValue);
                        }
                        promo.UsedSlots += 1;
                    }
                }

                var totalAmount = Math.Max(0, subtotal - discountAmount);
                var bookingCode = GenerateBookingCode();
                var holdExpiresAt = DateTime.Now.AddMinutes(5); // 5-minute temporary hold

                var booking = new Booking
                {
                    BookingCode = bookingCode,
                    UserId = userId,
                    CustomerName = request.CustomerName.Trim(),
                    CustomerPhone = request.CustomerPhone.Trim(),
                    CustomerEmail = request.CustomerEmail.Trim(),
                    BookingType = request.BookingType,
                    PromotionId = appliedPromotionId,
                    SubtotalAmount = subtotal,
                    DiscountAmount = discountAmount,
                    TotalAmount = totalAmount,
                    PaymentMethod = request.PaymentMethod,
                    PaymentStatus = "Pending Payment",
                    BookingStatus = "Temporary Hold",
                    HoldExpiresAt = holdExpiresAt,
                    ServiceStartDate = request.ServiceStartDate,
                    ReminderSent = false,
                    Notes = request.Notes?.Trim(),
                    CreatedAt = DateTime.Now
                };

                await _bookingRepository.AddAsync(booking);
                await _context.SaveChangesAsync();

                // Save details
                foreach (var d in details)
                {
                    d.BookingId = booking.BookingId;
                    await _context.BookingDetails.AddAsync(d);
                }

                // Create initial Payment entry
                var isCashPayment = string.Equals(request.PaymentMethod, "CASH", StringComparison.OrdinalIgnoreCase);
                if (isCashPayment)
                {
                    booking.BookingStatus = "Confirmed";
                    booking.HoldExpiresAt = null;
                }

                var payment = new Payment
                {
                    BookingId = booking.BookingId,
                    PaymentMethod = request.PaymentMethod,
                    Amount = totalAmount,
                    Currency = "USD",
                    PaymentStatus = "PENDING",
                    ExpiredAt = holdExpiresAt,
                    CreatedAt = DateTime.Now
                };
                await _context.Payments.AddAsync(payment);

                await _context.SaveChangesAsync();
                await transaction.CommitAsync();

                _logger.LogInformation("Booking {BookingCode} created successfully. Hold expires at: {ExpiresAt}", bookingCode, holdExpiresAt);

                var loaded = await _bookingRepository.GetByBookingCodeAsync(bookingCode);
                return ApiResult<BookingResponse>.Success(_mapper.Map<BookingResponse>(loaded), "Booking successful! Please complete your payment within 5 minutes.");
            }
            catch (Exception ex)
            {
                await transaction.RollbackAsync();
                _logger.LogError(ex, "Error occurred while creating booking.");
                return ApiResult<BookingResponse>.Failure("BOOKING_FAILED", "Failed to create booking: " + ex.Message);
            }
        }

        public async Task<ApiResult<BookingResponse>> GetBookingByCodeAsync(string bookingCode, int? userId = null, bool isAdmin = false)
        {
            var booking = await _bookingRepository.GetByBookingCodeAsync(bookingCode);
            // Not found and not allowed look the same, so codes of other users' bookings cannot be probed.
            if (booking == null || !CanAccess(booking, userId, isAdmin))
            {
                return ApiResult<BookingResponse>.Failure("BOOKING_NOT_FOUND", "Booking not found.");
            }

            var response = _mapper.Map<BookingResponse>(booking);
            return ApiResult<BookingResponse>.Success(response);
        }

        /// <summary>
        /// Admin: any booking. A booking owned by an account: only that account.
        /// A guest booking (no account): whoever holds its unguessable booking code.
        /// </summary>
        private static bool CanAccess(Booking booking, int? userId, bool isAdmin) =>
            isAdmin || !booking.UserId.HasValue || (userId.HasValue && booking.UserId.Value == userId.Value);

        // BK + date + 10 random chars (~50 bits), e.g. BK261220-7QK2M9XH4C. Fits booking_code VARCHAR(30).
        private static string GenerateBookingCode()
        {
            const string alphabet = "ABCDEFGHJKMNPQRSTUVWXYZ23456789";
            var chars = new char[10];
            for (var i = 0; i < chars.Length; i++)
            {
                chars[i] = alphabet[RandomNumberGenerator.GetInt32(alphabet.Length)];
            }
            return $"BK{DateTime.Now:yyMMdd}-{new string(chars)}";
        }

        public async Task<ApiResult<PagedResult<BookingResponse>>> GetUserBookingsAsync(int userId, BookingQueryParameters parameters)
        {
            var paged = await _bookingRepository.GetBookingsPagedAsync(parameters, userId);
            var dtos = _mapper.Map<IReadOnlyList<BookingResponse>>(paged.Items);
            var result = new PagedResult<BookingResponse>(dtos, paged.TotalItems, paged.PageNumber, paged.PageSize);
            return ApiResult<PagedResult<BookingResponse>>.Success(result);
        }

        public async Task<ApiResult<PagedResult<BookingResponse>>> GetAllBookingsAsync(BookingQueryParameters parameters)
        {
            var paged = await _bookingRepository.GetBookingsPagedAsync(parameters);
            var dtos = _mapper.Map<IReadOnlyList<BookingResponse>>(paged.Items);
            var result = new PagedResult<BookingResponse>(dtos, paged.TotalItems, paged.PageNumber, paged.PageSize);
            return ApiResult<PagedResult<BookingResponse>>.Success(result);
        }

        public async Task<ApiResult<bool>> CancelBookingAsync(string bookingCode, int? userId = null, bool isAdmin = false)
        {
            var booking = await _bookingRepository.GetByBookingCodeAsync(bookingCode);
            if (booking == null || !CanAccess(booking, userId, isAdmin))
            {
                return ApiResult<bool>.Failure("BOOKING_NOT_FOUND", "Booking not found.");
            }

            // A paid booking needs a refund, so only an admin may cancel it.
            if (!isAdmin && (booking.PaymentStatus == "Paid" || booking.PaymentStatus == "Đã thanh toán"))
            {
                return ApiResult<bool>.Failure("CANNOT_CANCEL_PAID", "This booking has already been paid. Please contact support to cancel and request a refund.");
            }

            if (booking.BookingStatus == "Cancelled" || booking.BookingStatus == "Completed" || booking.BookingStatus == "Hủy" || booking.BookingStatus == "Hoàn tất")
            {
                return ApiResult<bool>.Failure("CANNOT_CANCEL", $"Cannot cancel a booking that is currently {booking.BookingStatus}.");
            }

            using var transaction = await _context.Database.BeginTransactionAsync();
            try
            {
                booking.BookingStatus = "Cancelled";
                if (booking.PaymentStatus == "Pending Payment" || booking.PaymentStatus == "Chờ thanh toán")
                {
                    booking.PaymentStatus = "Payment Expired";
                }

                // Revert slots
                foreach (var detail in booking.BookingDetails)
                {
                    if (detail.ServiceCategory == "TOUR" && detail.DepartureId.HasValue)
                    {
                        var dep = await _context.TourDepartures.FindAsync(detail.DepartureId.Value);
                        if (dep != null)
                        {
                            dep.BookedSlots = Math.Max(0, dep.BookedSlots - detail.Quantity);
                            if (dep.BookedSlots < dep.MaxSlots && (dep.Status == "Sold Out" || dep.Status == "Hết chỗ"))
                            {
                                dep.Status = "Available";
                            }
                        }
                    }
                    else if (detail.ServiceCategory == "TRANSPORT_TICKET" && detail.ScheduleId.HasValue)
                    {
                        var sched = await _context.Schedules.FindAsync(detail.ScheduleId.Value);
                        if (sched != null)
                        {
                            sched.AvailableSeats += detail.Quantity;
                            if (sched.Status == "Sold Out" || sched.Status == "Hết chỗ")
                            {
                                sched.Status = "Available";
                            }
                        }
                    }
                }

                if (booking.PromotionId.HasValue)
                {
                    var promo = await _context.Promotions.FindAsync(booking.PromotionId.Value);
                    if (promo != null)
                    {
                        promo.UsedSlots = Math.Max(0, promo.UsedSlots - 1);
                    }
                }

                foreach (var p in booking.Payments.Where(p => p.PaymentStatus == "PENDING"))
                {
                    p.PaymentStatus = "EXPIRED";
                }

                await _context.SaveChangesAsync();
                await transaction.CommitAsync();

                return ApiResult<bool>.Success(true, "Booking cancelled successfully.");
            }
            catch (Exception ex)
            {
                await transaction.RollbackAsync();
                _logger.LogError(ex, "Error occurred while cancelling booking.");
                return ApiResult<bool>.Failure("CANCEL_FAILED", "Failed to cancel booking: " + ex.Message);
            }
        }

        public async Task<ApiResult<int>> ReleaseExpiredBookingsAsync()
        {
            var count = await _bookingRepository.ReleaseExpiredBookingsAsync();
            return ApiResult<int>.Success(count, "Released expired temporary hold bookings.");
        }
    }
}