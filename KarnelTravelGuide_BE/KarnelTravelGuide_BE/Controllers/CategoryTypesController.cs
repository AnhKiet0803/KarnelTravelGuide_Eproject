using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using KarnelTravelGuide_BE.DTOs.Category;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Services;

namespace KarnelTravelGuide_BE.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class CategoryTypesController : ControllerBase
    {
        private readonly ICategoryTypeService _categoryTypeService;

        public CategoryTypesController(ICategoryTypeService categoryTypeService)
        {
            _categoryTypeService = categoryTypeService;
        }

        [HttpGet]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<List<CategoryTypeDto>>>> GetAll()
        {
            var result = await _categoryTypeService.GetAllAsync();
            return Ok(result);
        }

        [HttpGet("{id}")]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<CategoryTypeDto>>> GetById(int id)
        {
            var result = await _categoryTypeService.GetByIdAsync(id);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }

        [HttpPost]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<CategoryTypeDto>>> Create([FromBody] CreateUpdateCategoryTypeDto dto)
        {
            var result = await _categoryTypeService.CreateAsync(dto);
            return Ok(result);
        }

        [HttpPut("{id}")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<CategoryTypeDto>>> Update(int id, [FromBody] CreateUpdateCategoryTypeDto dto)
        {
            var result = await _categoryTypeService.UpdateAsync(id, dto);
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
            var result = await _categoryTypeService.DeleteAsync(id);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }
    }
}
