using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using KarnelTravelGuide_BE.DTOs.Transport;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Services;

namespace KarnelTravelGuide_BE.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class TransportController : ControllerBase
    {
        private readonly ITransportService _transportService;

        public TransportController(ITransportService transportService)
        {
            _transportService = transportService;
        }

        // Routes
        [HttpGet("routes")]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<List<TransportRouteDto>>>> GetAllRoutes()
        {
            var result = await _transportService.GetAllRoutesAsync();
            return Ok(result);
        }

        [HttpGet("routes/{id}")]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<TransportRouteDto>>> GetRouteById(int id)
        {
            var result = await _transportService.GetRouteByIdAsync(id);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }

        [HttpPost("routes")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<TransportRouteDto>>> CreateRoute([FromBody] CreateUpdateTransportRouteDto dto)
        {
            var result = await _transportService.CreateRouteAsync(dto);
            if (!result.IsSuccess)
            {
                return BadRequest(result);
            }
            return Ok(result);
        }

        [HttpPut("routes/{id}")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<TransportRouteDto>>> UpdateRoute(int id, [FromBody] CreateUpdateTransportRouteDto dto)
        {
            var result = await _transportService.UpdateRouteAsync(id, dto);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }

        [HttpDelete("routes/{id}")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<bool>>> DeleteRoute(int id)
        {
            var result = await _transportService.DeleteRouteAsync(id);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }

        // Schedules
        [HttpGet("schedules")]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<PagedResult<ScheduleDto>>>> GetSchedules([FromQuery] ScheduleQueryParameters parameters)
        {
            var result = await _transportService.GetSchedulesPagedAsync(parameters);
            return Ok(result);
        }

        [HttpGet("schedules/{id}")]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<ScheduleDto>>> GetScheduleById(int id)
        {
            var result = await _transportService.GetScheduleByIdAsync(id);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }

        [HttpPost("schedules")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<ScheduleDto>>> CreateSchedule([FromBody] CreateUpdateScheduleDto dto)
        {
            var result = await _transportService.CreateScheduleAsync(dto);
            return Ok(result);
        }

        [HttpPut("schedules/{id}")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<ScheduleDto>>> UpdateSchedule(int id, [FromBody] CreateUpdateScheduleDto dto)
        {
            var result = await _transportService.UpdateScheduleAsync(id, dto);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }

        [HttpDelete("schedules/{id}")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<bool>>> DeleteSchedule(int id)
        {
            var result = await _transportService.DeleteScheduleAsync(id);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }
    }
}
