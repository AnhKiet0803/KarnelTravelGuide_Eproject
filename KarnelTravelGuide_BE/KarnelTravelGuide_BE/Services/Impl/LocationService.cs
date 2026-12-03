using AutoMapper;
using KarnelTravelGuide_BE.DTOs.Location;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Repositories;

namespace KarnelTravelGuide_BE.Services.Impl
{
    public class LocationService : ILocationService
    {
        private readonly ILocationRepository _locationRepository;
        private readonly IMapper _mapper;

        public LocationService(ILocationRepository locationRepository, IMapper mapper)
        {
            _locationRepository = locationRepository;
            _mapper = mapper;
        }

        public async Task<ApiResult<List<LocationDto>>> GetAllAsync()
        {
            var list = await _locationRepository.GetAllAsync();
            var dtos = _mapper.Map<List<LocationDto>>(list);
            return ApiResult<List<LocationDto>>.Success(dtos);
        }

        public async Task<ApiResult<LocationDto>> GetByIdAsync(int id)
        {
            var item = await _locationRepository.GetByIdAsync(id);
            if (item == null)
            {
                return ApiResult<LocationDto>.Failure("LOCATION_NOT_FOUND", "Location not found.");
            }
            return ApiResult<LocationDto>.Success(_mapper.Map<LocationDto>(item));
        }

        public async Task<ApiResult<LocationDto>> CreateAsync(CreateUpdateLocationDto dto)
        {
            var entity = _mapper.Map<Location>(dto);
            await _locationRepository.AddAsync(entity);
            await _locationRepository.SaveChangesAsync();
            return ApiResult<LocationDto>.Success(_mapper.Map<LocationDto>(entity), "Location created successfully.");
        }

        public async Task<ApiResult<LocationDto>> UpdateAsync(int id, CreateUpdateLocationDto dto)
        {
            var entity = await _locationRepository.GetByIdAsync(id);
            if (entity == null)
            {
                return ApiResult<LocationDto>.Failure("LOCATION_NOT_FOUND", "Location not found.");
            }
            _mapper.Map(dto, entity);
            _locationRepository.Update(entity);
            await _locationRepository.SaveChangesAsync();
            return ApiResult<LocationDto>.Success(_mapper.Map<LocationDto>(entity), "Location updated successfully.");
        }

        public async Task<ApiResult<bool>> DeleteAsync(int id)
        {
            var entity = await _locationRepository.GetByIdAsync(id);
            if (entity == null)
            {
                return ApiResult<bool>.Failure("LOCATION_NOT_FOUND", "Location not found.");
            }
            _locationRepository.Remove(entity);
            await _locationRepository.SaveChangesAsync();
            return ApiResult<bool>.Success(true, "Location deleted successfully.");
        }
    }
}