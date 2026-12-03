using AutoMapper;
using KarnelTravelGuide_BE.DTOs.TouristSpot;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Repositories;

namespace KarnelTravelGuide_BE.Services.Impl
{
    public class TouristSpotService : ITouristSpotService
    {
        private readonly ITouristSpotRepository _spotRepository;
        private readonly IMapper _mapper;

        public TouristSpotService(ITouristSpotRepository spotRepository, IMapper mapper)
        {
            _spotRepository = spotRepository;
            _mapper = mapper;
        }

        public async Task<ApiResult<PagedResult<TouristSpotDto>>> GetSpotsPagedAsync(TouristSpotQueryParameters parameters)
        {
            var paged = await _spotRepository.GetSpotsPagedAsync(parameters);
            var dtos = _mapper.Map<IReadOnlyList<TouristSpotDto>>(paged.Items);
            var result = new PagedResult<TouristSpotDto>(dtos, paged.TotalItems, paged.PageNumber, paged.PageSize);
            return ApiResult<PagedResult<TouristSpotDto>>.Success(result);
        }

        public async Task<ApiResult<List<TouristSpotDto>>> GetFeaturedSpotsAsync()
        {
            var list = await _spotRepository.GetFeaturedSpotsAsync();
            var dtos = _mapper.Map<List<TouristSpotDto>>(list);
            return ApiResult<List<TouristSpotDto>>.Success(dtos);
        }

        public async Task<ApiResult<TouristSpotDto>> GetByIdAsync(int id)
        {
            var spot = await _spotRepository.GetSpotWithDetailsAsync(id);
            if (spot == null)
            {
                return ApiResult<TouristSpotDto>.Failure("SPOT_NOT_FOUND", "Tourist spot not found.");
            }
            return ApiResult<TouristSpotDto>.Success(_mapper.Map<TouristSpotDto>(spot));
        }

        public async Task<ApiResult<TouristSpotDto>> CreateAsync(CreateUpdateTouristSpotDto dto)
        {
            var entity = _mapper.Map<TouristSpot>(dto);
            entity.CreatedAt = DateTime.UtcNow;
            await _spotRepository.AddAsync(entity);
            await _spotRepository.SaveChangesAsync();

            var loaded = await _spotRepository.GetSpotWithDetailsAsync(entity.SpotId);
            return ApiResult<TouristSpotDto>.Success(_mapper.Map<TouristSpotDto>(loaded), "Tourist spot created successfully.");
        }

        public async Task<ApiResult<TouristSpotDto>> UpdateAsync(int id, CreateUpdateTouristSpotDto dto)
        {
            var spot = await _spotRepository.GetByIdAsync(id);
            if (spot == null)
            {
                return ApiResult<TouristSpotDto>.Failure("SPOT_NOT_FOUND", "Tourist spot not found.");
            }

            _mapper.Map(dto, spot);
            _spotRepository.Update(spot);
            await _spotRepository.SaveChangesAsync();

            var loaded = await _spotRepository.GetSpotWithDetailsAsync(id);
            return ApiResult<TouristSpotDto>.Success(_mapper.Map<TouristSpotDto>(loaded), "Tourist spot updated successfully.");
        }

        public async Task<ApiResult<bool>> DeleteAsync(int id)
        {
            var spot = await _spotRepository.GetByIdAsync(id);
            if (spot == null)
            {
                return ApiResult<bool>.Failure("SPOT_NOT_FOUND", "Tourist spot not found.");
            }

            _spotRepository.Remove(spot);
            await _spotRepository.SaveChangesAsync();
            return ApiResult<bool>.Success(true, "Tourist spot deleted successfully.");
        }
    }
}