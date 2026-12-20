using System.Net.Http.Headers;
using System.Text;
using System.Text.Json;
using AutoMapper;
using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.DTOs.Payment;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Repositories;

namespace KarnelTravelGuide_BE.Services.Impl
{
    public class PaypalService : IPaypalService
    {
        private readonly IConfiguration _configuration;
        private readonly IBookingRepository _bookingRepository;
        private readonly IPaymentRepository _paymentRepository;
        private readonly KarnelTravelGuideDbContext _context;
        private readonly IHttpClientFactory _httpClientFactory;
        private readonly IMapper _mapper;
        private readonly ILogger<PaypalService> _logger;
        private static readonly SemaphoreSlim _captureLock = new(1, 1);

        public PaypalService(
            IConfiguration configuration,
            IBookingRepository bookingRepository,
            IPaymentRepository paymentRepository,
            KarnelTravelGuideDbContext context,
            IHttpClientFactory httpClientFactory,
            IMapper mapper,
            ILogger<PaypalService> logger)
        {
            _configuration = configuration;
            _bookingRepository = bookingRepository;
            _paymentRepository = paymentRepository;
            _context = context;
            _httpClientFactory = httpClientFactory;
            _mapper = mapper;
            _logger = logger;
        }

        private string BaseUrl => _configuration["PayPal:BaseUrl"]?.TrimEnd('/') ?? "https://api-m.sandbox.paypal.com";
        private string ClientId => _configuration["PayPal:ClientId"] ?? "sb";
        private string ClientSecret => _configuration["PayPal:ClientSecret"] ?? "";
        private string ReturnUrl => _configuration["PayPal:ReturnUrl"] ?? "http://localhost:5173/payment/paypal/success";
        private string CancelUrl => _configuration["PayPal:CancelUrl"] ?? "http://localhost:5173/payment/paypal/cancel";

        private async Task<string> GetAccessTokenAsync()
        {
            var client = _httpClientFactory.CreateClient("PayPal");
            var credentials = Convert.ToBase64String(Encoding.UTF8.GetBytes($"{ClientId}:{ClientSecret}"));

            var request = new HttpRequestMessage(HttpMethod.Post, $"{BaseUrl}/v1/oauth2/token");
            request.Headers.Authorization = new AuthenticationHeaderValue("Basic", credentials);
            request.Content = new FormUrlEncodedContent(new[]
            {
                new KeyValuePair<string, string>("grant_type", "client_credentials")
            });

            var response = await client.SendAsync(request);
            var content = await response.Content.ReadAsStringAsync();

            if (!response.IsSuccessStatusCode)
            {
                _logger.LogError("PayPal OAuth2 authentication error: {Content}", content);
                throw new InvalidOperationException("Unable to retrieve authentication token from PayPal.");
            }

            using var doc = JsonDocument.Parse(content);
            return doc.RootElement.GetProperty("access_token").GetString()!;
        }

        public async Task<ApiResult<PaypalOrderResponse>> CreateOrderAsync(string bookingCode)
        {
            var booking = await _bookingRepository.GetByBookingCodeAsync(bookingCode);
            if (booking == null)
            {
                return ApiResult<PaypalOrderResponse>.Failure("BOOKING_NOT_FOUND", "Booking code not found.");
            }

            if (booking.PaymentStatus == "Paid" || booking.PaymentStatus == "Đã thanh toán")
            {
                return ApiResult<PaypalOrderResponse>.Failure("ALREADY_PAID", "This booking has already been paid.");
            }

            if (booking.BookingStatus == "Cancelled" || booking.BookingStatus == "Hủy" || (booking.HoldExpiresAt.HasValue && booking.HoldExpiresAt.Value < DateTime.Now))
            {
                return ApiResult<PaypalOrderResponse>.Failure("HOLD_EXPIRED", "The 5-minute hold period for this booking has expired.");
            }

            try
            {
                var token = await GetAccessTokenAsync();
                var client = _httpClientFactory.CreateClient("PayPal");

                var amountStr = booking.TotalAmount.ToString("0.00", System.Globalization.CultureInfo.InvariantCulture);

                var orderPayload = new
                {
                    intent = "CAPTURE",
                    purchase_units = new[]
                    {
                        new
                        {
                            reference_id = booking.BookingCode,
                            description = $"Karnel Travel Guide - Booking {booking.BookingCode}",
                            amount = new
                            {
                                currency_code = "USD",
                                value = amountStr
                            }
                        }
                    },
                    application_context = new
                    {
                        brand_name = "Karnel Travel Guide",
                        landing_page = "NO_PREFERENCE",
                        user_action = "PAY_NOW",
                        return_url = $"{ReturnUrl}?bookingCode={booking.BookingCode}",
                        cancel_url = $"{CancelUrl}?bookingCode={booking.BookingCode}"
                    }
                };

                var request = new HttpRequestMessage(HttpMethod.Post, $"{BaseUrl}/v2/checkout/orders");
                request.Headers.Authorization = new AuthenticationHeaderValue("Bearer", token);
                request.Content = new StringContent(JsonSerializer.Serialize(orderPayload), Encoding.UTF8, "application/json");

                var response = await client.SendAsync(request);
                var content = await response.Content.ReadAsStringAsync();

                if (!response.IsSuccessStatusCode)
                {
                    _logger.LogError("Error creating PayPal Order: {Content}", content);
                    return ApiResult<PaypalOrderResponse>.Failure("PAYPAL_ORDER_FAILED", "Unable to initialize order on PayPal.");
                }

                using var doc = JsonDocument.Parse(content);
                var root = doc.RootElement;
                var paypalOrderId = root.GetProperty("id").GetString()!;
                var status = root.GetProperty("status").GetString()!;

                string? approvalUrl = null;
                if (root.TryGetProperty("links", out var links) && links.ValueKind == JsonValueKind.Array)
                {
                    foreach (var link in links.EnumerateArray())
                    {
                        if (link.GetProperty("rel").GetString() == "approve")
                        {
                            approvalUrl = link.GetProperty("href").GetString();
                            break;
                        }
                    }
                }

                var payment = booking.Payments.FirstOrDefault(p => p.PaymentStatus == "PENDING");
                if (payment != null)
                {
                    payment.TransactionCode = paypalOrderId;
                    payment.GatewayResponse = content;
                }
                else
                {
                    booking.Payments.Add(new Entities.Payment
                    {
                        BookingId = booking.BookingId,
                        PaymentMethod = "PAYPAL",
                        TransactionCode = paypalOrderId,
                        Amount = booking.TotalAmount,
                        Currency = "USD",
                        PaymentStatus = "PENDING",
                        ExpiredAt = booking.HoldExpiresAt ?? DateTime.Now.AddMinutes(5),
                        GatewayResponse = content,
                        CreatedAt = DateTime.Now
                    });
                }
                await _context.SaveChangesAsync();

                var orderResponse = new PaypalOrderResponse
                {
                    PaypalOrderId = paypalOrderId,
                    Status = status,
                    ApprovalUrl = approvalUrl,
                    AmountUsd = booking.TotalAmount,
                    BookingCode = booking.BookingCode
                };

                return ApiResult<PaypalOrderResponse>.Success(orderResponse, "PayPal payment initialized successfully.");
            }
            catch (Exception ex)
            {
                _logger.LogError(ex, "Exception occurred while calling PayPal CreateOrder.");
                return ApiResult<PaypalOrderResponse>.Failure("PAYPAL_ERROR", ex.Message);
            }
        }

        public async Task<ApiResult<PaymentDto>> CaptureOrderAsync(string paypalOrderId, string bookingCode)
        {
            await _captureLock.WaitAsync();
            try
            {
                var booking = await _bookingRepository.GetByBookingCodeAsync(bookingCode);
                if (booking == null)
                {
                    return ApiResult<PaymentDto>.Failure("BOOKING_NOT_FOUND", "Booking code not found.");
                }

                if (booking.PaymentStatus == "Paid" || booking.PaymentStatus == "Đã thanh toán")
                {
                    var existingSuccessPayment = booking.Payments.FirstOrDefault(p => p.PaymentStatus == "SUCCESS");
                    return ApiResult<PaymentDto>.Success(_mapper.Map<PaymentDto>(existingSuccessPayment), "This booking has already been paid.");
                }

                // The PayPal order must be the one create-order issued for THIS booking (amount taken from the DB).
                // Otherwise an order paid for a cheaper booking could be used to mark this one as paid.
                if (string.IsNullOrWhiteSpace(paypalOrderId) ||
                    !booking.Payments.Any(p => p.TransactionCode == paypalOrderId))
                {
                    return ApiResult<PaymentDto>.Failure("PAYPAL_ORDER_MISMATCH", "This PayPal order does not belong to this booking.");
                }

                var token = await GetAccessTokenAsync();
                var client = _httpClientFactory.CreateClient("PayPal");

                var request = new HttpRequestMessage(HttpMethod.Post, $"{BaseUrl}/v2/checkout/orders/{paypalOrderId}/capture");
                request.Headers.Authorization = new AuthenticationHeaderValue("Bearer", token);
                request.Content = new StringContent("{}", Encoding.UTF8, "application/json");

                var response = await client.SendAsync(request);
                var content = await response.Content.ReadAsStringAsync();

                string? status = null;

                if (!response.IsSuccessStatusCode)
                {
                    // Check if PayPal order was already captured (ORDER_ALREADY_CAPTURED) or check order status via GET
                    if (content.Contains("ORDER_ALREADY_CAPTURED", StringComparison.OrdinalIgnoreCase))
                    {
                        status = "COMPLETED";
                    }
                    else
                    {
                        var getOrderReq = new HttpRequestMessage(HttpMethod.Get, $"{BaseUrl}/v2/checkout/orders/{paypalOrderId}");
                        getOrderReq.Headers.Authorization = new AuthenticationHeaderValue("Bearer", token);
                        var getOrderRes = await client.SendAsync(getOrderReq);
                        if (getOrderRes.IsSuccessStatusCode)
                        {
                            var orderJson = await getOrderRes.Content.ReadAsStringAsync();
                            using var orderDoc = JsonDocument.Parse(orderJson);
                            if (orderDoc.RootElement.TryGetProperty("status", out var stProp))
                            {
                                var orderStatus = stProp.GetString();
                                if (orderStatus == "COMPLETED")
                                {
                                    status = "COMPLETED";
                                    content = orderJson;
                                }
                            }
                        }
                    }

                    if (status != "COMPLETED")
                    {
                        _logger.LogError("Error capturing PayPal Order {Id}: {Content}", paypalOrderId, content);
                        return ApiResult<PaymentDto>.Failure("PAYPAL_CAPTURE_FAILED", "PayPal payment has not been approved yet or transaction failed. Please approve the payment on PayPal first.");
                    }
                }
                else
                {
                    using var doc = JsonDocument.Parse(content);
                    status = doc.RootElement.GetProperty("status").GetString();
                }

                if (status != "COMPLETED")
                {
                    return ApiResult<PaymentDto>.Failure("PAYMENT_NOT_COMPLETED", $"Payment not completed. Status: {status}");
                }

                // Execute ConfirmPaymentSuccess
                var confirmed = await _bookingRepository.ConfirmPaymentSuccessAsync(bookingCode, paypalOrderId, content);
                if (!confirmed)
                {
                    return ApiResult<PaymentDto>.Failure("CONFIRM_FAILED", "Unable to update booking status.");
                }

                var updatedBooking = await _bookingRepository.GetByBookingCodeAsync(bookingCode);
                var successPayment = updatedBooking?.Payments.FirstOrDefault(p => p.PaymentStatus == "SUCCESS");

                return ApiResult<PaymentDto>.Success(_mapper.Map<PaymentDto>(successPayment), "PayPal payment successful!");
            }
            catch (Exception ex)
            {
                _logger.LogError(ex, "Exception occurred while capturing PayPal Order {Id}", paypalOrderId);
                return ApiResult<PaymentDto>.Failure("PAYPAL_CAPTURE_ERROR", ex.Message);
            }
            finally
            {
                _captureLock.Release();
            }
        }
    }
}