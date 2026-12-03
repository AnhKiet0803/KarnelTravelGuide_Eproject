using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using KarnelTravelGuide_BE.DTOs.Payment;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Services;

namespace KarnelTravelGuide_BE.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class PaypalController : ControllerBase
    {
        private readonly IPaypalService _paypalService;

        public PaypalController(IPaypalService paypalService)
        {
            _paypalService = paypalService;
        }

        [HttpPost("create-order")]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<PaypalOrderResponse>>> CreateOrder([FromBody] CreatePaypalOrderReq req)
        {
            var result = await _paypalService.CreateOrderAsync(req.BookingCode);
            if (!result.IsSuccess)
            {
                return BadRequest(result);
            }
            return Ok(result);
        }

        [HttpPost("capture-order/{paypalOrderId}")]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<PaymentDto>>> CaptureOrder(
            string paypalOrderId,
            [FromBody] CapturePaypalOrderReq req)
        {
            var result = await _paypalService.CaptureOrderAsync(paypalOrderId, req.BookingCode);
            if (!result.IsSuccess)
            {
                return BadRequest(result);
            }
            return Ok(result);
        }
    }
}
