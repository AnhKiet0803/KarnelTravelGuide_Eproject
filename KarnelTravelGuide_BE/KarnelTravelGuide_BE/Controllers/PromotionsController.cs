using System.Security.Claims;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using KarnelTravelGuide_BE.DTOs.Promotion;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Services;

namespace KarnelTravelGuide_BE.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class PromotionsController : ControllerBase
    {
        private readonly IPromotionService _promotionService;
        private readonly ISystemLogService _systemLogService;

        public PromotionsController(IPromotionService promotionService, ISystemLogService systemLogService)
        {
            _promotionService = promotionService;
            _systemLogService = systemLogService;
        }

        private int? CurrentUserId =>
            int.TryParse(User.FindFirstValue(ClaimTypes.NameIdentifier), out var id) ? id : null;

        [HttpGet]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<List<PromotionDto>>>> GetAll()
        {
            var result = await _promotionService.GetAllAsync();
            return Ok(result);
        }

        [HttpGet("{id}")]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<PromotionDto>>> GetById(int id)
        {
            var result = await _promotionService.GetByIdAsync(id);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }

        [HttpPost("check")]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<CheckPromoResponse>>> CheckPromo([FromBody] CheckPromoRequest request)
        {
            var result = await _promotionService.CheckPromoAsync(request);
            if (!result.IsSuccess)
            {
                return BadRequest(result);
            }
            return Ok(result);
        }

        [HttpPost]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<PromotionDto>>> Create([FromBody] CreateUpdatePromotionDto dto)
        {
            var result = await _promotionService.CreateAsync(dto);
            if (!result.IsSuccess)
            {
                return BadRequest(result);
            }
            await _systemLogService.LogAsync(SystemLogActions.PromotionCreate,
                $"Created promotion {result.Data?.PromoCode} (#{result.Data?.PromotionId}).", CurrentUserId);
            return Ok(result);
        }

        [HttpPut("{id}")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<PromotionDto>>> Update(int id, [FromBody] CreateUpdatePromotionDto dto)
        {
            var result = await _promotionService.UpdateAsync(id, dto);
            if (!result.IsSuccess)
            {
                return result.ErrorCode == "PROMO_NOT_FOUND" ? NotFound(result) : BadRequest(result);
            }
            await _systemLogService.LogAsync(SystemLogActions.PromotionUpdate,
                $"Updated promotion {result.Data?.PromoCode} (#{id}).", CurrentUserId);
            return Ok(result);
        }

        [HttpDelete("{id}")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<bool>>> Delete(int id)
        {
            var result = await _promotionService.DeleteAsync(id);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            await _systemLogService.LogAsync(SystemLogActions.PromotionDelete, $"Deleted promotion #{id}.", CurrentUserId);
            return Ok(result);
        }
    }
}
