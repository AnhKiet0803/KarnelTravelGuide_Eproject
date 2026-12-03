using AutoMapper;
using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.DTOs.Category;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Services.Impl
{
    public class CategoryTypeService : ICategoryTypeService
    {
        private readonly KarnelTravelGuideDbContext _context;
        private readonly IMapper _mapper;

        public CategoryTypeService(KarnelTravelGuideDbContext context, IMapper mapper)
        {
            _context = context;
            _mapper = mapper;
        }

        public async Task<ApiResult<List<CategoryTypeDto>>> GetAllAsync()
        {
            var list = await _context.CategoryTypes.AsNoTracking().ToListAsync();
            return ApiResult<List<CategoryTypeDto>>.Success(_mapper.Map<List<CategoryTypeDto>>(list));
        }

        public async Task<ApiResult<CategoryTypeDto>> GetByIdAsync(int id)
        {
            var item = await _context.CategoryTypes.FindAsync(id);
            if (item == null)
            {
                return ApiResult<CategoryTypeDto>.Failure("CATEGORY_NOT_FOUND", "Category not found.");
            }
            return ApiResult<CategoryTypeDto>.Success(_mapper.Map<CategoryTypeDto>(item));
        }

        public async Task<ApiResult<CategoryTypeDto>> CreateAsync(CreateUpdateCategoryTypeDto dto)
        {
            var entity = _mapper.Map<CategoryType>(dto);
            await _context.CategoryTypes.AddAsync(entity);
            await _context.SaveChangesAsync();
            return ApiResult<CategoryTypeDto>.Success(_mapper.Map<CategoryTypeDto>(entity), "Category created successfully.");
        }

        public async Task<ApiResult<CategoryTypeDto>> UpdateAsync(int id, CreateUpdateCategoryTypeDto dto)
        {
            var entity = await _context.CategoryTypes.FindAsync(id);
            if (entity == null)
            {
                return ApiResult<CategoryTypeDto>.Failure("CATEGORY_NOT_FOUND", "Category not found.");
            }
            _mapper.Map(dto, entity);
            _context.CategoryTypes.Update(entity);
            await _context.SaveChangesAsync();
            return ApiResult<CategoryTypeDto>.Success(_mapper.Map<CategoryTypeDto>(entity), "Category updated successfully.");
        }

        public async Task<ApiResult<bool>> DeleteAsync(int id)
        {
            var entity = await _context.CategoryTypes.FindAsync(id);
            if (entity == null)
            {
                return ApiResult<bool>.Failure("CATEGORY_NOT_FOUND", "Category not found.");
            }
            _context.CategoryTypes.Remove(entity);
            await _context.SaveChangesAsync();
            return ApiResult<bool>.Success(true, "Category deleted successfully.");
        }
    }
}