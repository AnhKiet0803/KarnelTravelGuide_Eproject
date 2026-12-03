using AutoMapper;
using KarnelTravelGuide_BE.DTOs.Vehicle;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Repositories;

namespace KarnelTravelGuide_BE.Services.Impl
{
    public class VehicleService : IVehicleService
    {
        private readonly IVehicleRepository _vehicleRepository;
        private readonly IMapper _mapper;

        public VehicleService(IVehicleRepository vehicleRepository, IMapper mapper)
        {
            _vehicleRepository = vehicleRepository;
            _mapper = mapper;
        }

        public async Task<ApiResult<List<VehicleDto>>> GetAllAsync()
        {
            var list = await _vehicleRepository.GetAllAsync();
            return ApiResult<List<VehicleDto>>.Success(_mapper.Map<List<VehicleDto>>(list));
        }

        public async Task<ApiResult<VehicleDto>> GetByIdAsync(int id)
        {
            var vehicle = await _vehicleRepository.GetByIdAsync(id);
            if (vehicle == null)
            {
                return ApiResult<VehicleDto>.Failure("VEHICLE_NOT_FOUND", "Vehicle not found.");
            }
            return ApiResult<VehicleDto>.Success(_mapper.Map<VehicleDto>(vehicle));
        }

        public async Task<ApiResult<VehicleDto>> CreateAsync(CreateUpdateVehicleDto dto)
        {
            var entity = _mapper.Map<Vehicle>(dto);
            await _vehicleRepository.AddAsync(entity);
            await _vehicleRepository.SaveChangesAsync();
            return ApiResult<VehicleDto>.Success(_mapper.Map<VehicleDto>(entity), "Vehicle created successfully.");
        }

        public async Task<ApiResult<VehicleDto>> UpdateAsync(int id, CreateUpdateVehicleDto dto)
        {
            var entity = await _vehicleRepository.GetByIdAsync(id);
            if (entity == null)
            {
                return ApiResult<VehicleDto>.Failure("VEHICLE_NOT_FOUND", "Vehicle not found.");
            }
            _mapper.Map(dto, entity);
            _vehicleRepository.Update(entity);
            await _vehicleRepository.SaveChangesAsync();
            return ApiResult<VehicleDto>.Success(_mapper.Map<VehicleDto>(entity), "Vehicle updated successfully.");
        }

        public async Task<ApiResult<bool>> DeleteAsync(int id)
        {
            var entity = await _vehicleRepository.GetByIdAsync(id);
            if (entity == null)
            {
                return ApiResult<bool>.Failure("VEHICLE_NOT_FOUND", "Vehicle not found.");
            }
            _vehicleRepository.Remove(entity);
            await _vehicleRepository.SaveChangesAsync();
            return ApiResult<bool>.Success(true, "Vehicle deleted successfully.");
        }
    }
}