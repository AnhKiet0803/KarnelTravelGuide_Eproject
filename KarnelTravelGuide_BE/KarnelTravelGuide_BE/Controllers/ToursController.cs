using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using KarnelTravelGuide_BE.DTOs.Tour;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Services;

namespace KarnelTravelGuide_BE.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class ToursController : ControllerBase
    {
        private readonly ITourService _tourService;

        public ToursController(ITourService tourService)
        {
            _tourService = tourService;
        }

        [HttpGet]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<PagedResult<TourPackageDto>>>> GetTours([FromQuery] TourQueryParameters parameters)
        {
            var result = await _tourService.GetToursPagedAsync(parameters);
            return Ok(result);
        }

        [HttpGet("effective-prices")]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<List<TourEffectivePriceDto>>>> GetEffectivePrices()
        {
            var result = await _tourService.GetEffectivePricesAsync();
            return Ok(result);
        }

        [HttpGet("{id}")]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<TourPackageDto>>> GetById(int id)
        {
            var result = await _tourService.GetTourDetailAsync(tourId: id);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }

        [HttpGet("code/{tourCode}")]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<TourPackageDto>>> GetByCode(string tourCode)
        {
            var result = await _tourService.GetTourByCodeAsync(tourCode);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }

        [HttpPost]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<TourPackageDto>>> Create([FromBody] CreateUpdateTourPackageDto dto)
        {
            var result = await _tourService.CreateTourAsync(dto);
            if (!result.IsSuccess)
            {
                return BadRequest(result);
            }
            return Ok(result);
        }

        [HttpPut("{id}")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<TourPackageDto>>> Update(int id, [FromBody] CreateUpdateTourPackageDto dto)
        {
            var result = await _tourService.UpdateTourAsync(id, dto);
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
            var result = await _tourService.DeleteTourAsync(id);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }

        // Departures
        [HttpGet("{id}/departures")]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<List<TourDepartureDto>>>> GetDepartures(int id)
        {
            var result = await _tourService.GetDeparturesAsync(id);
            return Ok(result);
        }

        [HttpPost("departures")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<TourDepartureDto>>> AddDeparture([FromBody] CreateTourDepartureDto dto)
        {
            var result = await _tourService.AddDepartureAsync(dto);
            return Ok(result);
        }

        [HttpPut("departures/{departureId}")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<TourDepartureDto>>> UpdateDeparture(int departureId, [FromBody] CreateTourDepartureDto dto)
        {
            var result = await _tourService.UpdateDepartureAsync(departureId, dto);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }
    }
}
