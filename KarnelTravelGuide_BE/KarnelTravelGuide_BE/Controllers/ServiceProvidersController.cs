using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using KarnelTravelGuide_BE.DTOs.ServiceProvider;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Services;

namespace KarnelTravelGuide_BE.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class ServiceProvidersController : ControllerBase
    {
        private readonly IServiceProviderService _providerService;

        public ServiceProvidersController(IServiceProviderService providerService)
        {
            _providerService = providerService;
        }

        [HttpGet]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<PagedResult<ServiceProviderDto>>>> GetProviders([FromQuery] ServiceProviderQueryParameters parameters)
        {
            var result = await _providerService.GetProvidersPagedAsync(parameters);
            return Ok(result);
        }

        [HttpGet("{id}")]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<ServiceProviderDto>>> GetById(int id)
        {
            var result = await _providerService.GetByIdAsync(id);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }

        [HttpGet("{id}/available-rooms")]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<List<RoomAvailabilityDto>>>> GetAvailableRooms(
            int id,
            [FromQuery] DateOnly checkIn,
            [FromQuery] DateOnly checkOut)
        {
            var result = await _providerService.GetAvailableRoomsAsync(id, checkIn, checkOut);
            if (!result.IsSuccess)
            {
                return BadRequest(result);
            }
            return Ok(result);
        }

        [HttpPost]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<ServiceProviderDto>>> Create([FromBody] CreateUpdateServiceProviderDto dto)
        {
            var result = await _providerService.CreateAsync(dto);
            return Ok(result);
        }

        [HttpPut("{id}")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<ServiceProviderDto>>> Update(int id, [FromBody] CreateUpdateServiceProviderDto dto)
        {
            var result = await _providerService.UpdateAsync(id, dto);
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
            var result = await _providerService.DeleteAsync(id);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }

        // Room / Table item endpoints
        [HttpPost("items")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<ServiceItemDto>>> AddItem([FromBody] CreateUpdateServiceItemDto dto)
        {
            var result = await _providerService.AddServiceItemAsync(dto);
            if (!result.IsSuccess)
            {
                return BadRequest(result);
            }
            return Ok(result);
        }

        [HttpPut("items/{itemId}")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<ServiceItemDto>>> UpdateItem(int itemId, [FromBody] CreateUpdateServiceItemDto dto)
        {
            var result = await _providerService.UpdateServiceItemAsync(itemId, dto);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }

        [HttpDelete("items/{itemId}")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<bool>>> DeleteItem(int itemId)
        {
            var result = await _providerService.DeleteServiceItemAsync(itemId);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }
    }
}
