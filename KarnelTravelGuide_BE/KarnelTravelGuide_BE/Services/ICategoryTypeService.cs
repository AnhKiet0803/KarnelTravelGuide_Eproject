using KarnelTravelGuide_BE.DTOs.Category;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Services
{
    public interface ICategoryTypeService
    {
        Task<ApiResult<List<CategoryTypeDto>>> GetAllAsync();
        Task<ApiResult<CategoryTypeDto>> GetByIdAsync(int id);
        Task<ApiResult<CategoryTypeDto>> CreateAsync(CreateUpdateCategoryTypeDto dto);
        Task<ApiResult<CategoryTypeDto>> UpdateAsync(int id, CreateUpdateCategoryTypeDto dto);
        Task<ApiResult<bool>> DeleteAsync(int id);
    }
}
