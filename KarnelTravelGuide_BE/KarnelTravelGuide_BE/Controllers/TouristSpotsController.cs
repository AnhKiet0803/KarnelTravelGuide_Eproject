using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using KarnelTravelGuide_BE.DTOs.TouristSpot;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Services;

namespace KarnelTravelGuide_BE.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class TouristSpotsController : ControllerBase
    {
        private readonly ITouristSpotService _spotService;

        public TouristSpotsController(ITouristSpotService spotService)
        {
            _spotService = spotService;
        }

        [HttpGet]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<PagedResult<TouristSpotDto>>>> GetSpots([FromQuery] TouristSpotQueryParameters parameters)
        {
            var result = await _spotService.GetSpotsPagedAsync(parameters);
            return Ok(result);
        }

        [HttpGet("featured")]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<List<TouristSpotDto>>>> GetFeatured()
        {
            var result = await _spotService.GetFeaturedSpotsAsync();
            return Ok(result);
        }

        [HttpGet("{id}")]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<TouristSpotDto>>> GetById(int id)
        {
            var result = await _spotService.GetByIdAsync(id);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }

        [HttpPost]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<TouristSpotDto>>> Create([FromBody] CreateUpdateTouristSpotDto dto)
        {
            var result = await _spotService.CreateAsync(dto);
            return Ok(result);
        }

        [HttpPut("{id}")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<TouristSpotDto>>> Update(int id, [FromBody] CreateUpdateTouristSpotDto dto)
        {
            var result = await _spotService.UpdateAsync(id, dto);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }

        [HttpDelete("{id}")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<bool>>> Delete(int id)
        {
            var result = await _spotService.DeleteAsync(id);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }
    }
}
