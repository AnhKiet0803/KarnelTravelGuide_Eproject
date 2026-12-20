using System.Security.Claims;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using KarnelTravelGuide_BE.DTOs.Booking;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Services;

namespace KarnelTravelGuide_BE.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class BookingsController : ControllerBase
    {
        private readonly IBookingService _bookingService;

        public BookingsController(IBookingService bookingService)
        {
            _bookingService = bookingService;
        }

        [HttpPost]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<BookingResponse>>> Create([FromBody] CreateBookingRequest request)
        {
            int? userId = null;
            var userIdStr = User.FindFirstValue(ClaimTypes.NameIdentifier);
            if (int.TryParse(userIdStr, out var id))
            {
                userId = id;
            }

            var result = await _bookingService.CreateBookingAsync(request, userId);
            if (!result.IsSuccess)
            {
                return BadRequest(result);
            }
            return Ok(result);
        }

        [HttpGet("{bookingCode}")]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<BookingResponse>>> GetByCode(string bookingCode)
        {
            var result = await _bookingService.GetBookingByCodeAsync(bookingCode, CurrentUserId, User.IsInRole("Admin"));
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }

        [HttpGet("my-bookings")]
        [Authorize]
        public async Task<ActionResult<ApiResult<PagedResult<BookingResponse>>>> GetMyBookings([FromQuery] BookingQueryParameters parameters)
        {
            var userIdStr = User.FindFirstValue(ClaimTypes.NameIdentifier);
            if (!int.TryParse(userIdStr, out var userId))
            {
                return Unauthorized(ApiResult<PagedResult<BookingResponse>>.Failure("UNAUTHORIZED", "Unable to authenticate user."));
            }

            var result = await _bookingService.GetUserBookingsAsync(userId, parameters);
            return Ok(result);
        }

        [HttpGet("all")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<PagedResult<BookingResponse>>>> GetAll([FromQuery] BookingQueryParameters parameters)
        {
            var result = await _bookingService.GetAllBookingsAsync(parameters);
            return Ok(result);
        }

        [HttpPost("{bookingCode}/cancel")]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<bool>>> Cancel(string bookingCode)
        {
            var result = await _bookingService.CancelBookingAsync(bookingCode, CurrentUserId, User.IsInRole("Admin"));
            if (!result.IsSuccess)
            {
                return result.ErrorCode == "BOOKING_NOT_FOUND" ? NotFound(result) : BadRequest(result);
            }
            return Ok(result);
        }

        // Null for anonymous callers. [AllowAnonymous] actions still read the JWT when one is sent.
        private int? CurrentUserId =>
            int.TryParse(User.FindFirstValue(ClaimTypes.NameIdentifier), out var id) ? id : null;

        [HttpPost("release-expired")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<int>>> ReleaseExpired()
        {
            var result = await _bookingService.ReleaseExpiredBookingsAsync();
            return Ok(result);
        }
    }
}