using AutoMapper;
using KarnelTravelGuide_BE.DTOs.Transport;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Repositories;

namespace KarnelTravelGuide_BE.Services.Impl
{
    public class TransportService : ITransportService
    {
        private readonly ITransportRepository _transportRepository;
        private readonly IMapper _mapper;

        public TransportService(ITransportRepository transportRepository, IMapper mapper)
        {
            _transportRepository = transportRepository;
            _mapper = mapper;
        }

        public async Task<ApiResult<List<TransportRouteDto>>> GetAllRoutesAsync()
        {
            var routes = await _transportRepository.GetAllRoutesAsync();
            return ApiResult<List<TransportRouteDto>>.Success(_mapper.Map<List<TransportRouteDto>>(routes));
        }

        public async Task<ApiResult<TransportRouteDto>> GetRouteByIdAsync(int id)
        {
            var route = await _transportRepository.GetRouteByIdAsync(id);
            if (route == null)
            {
                return ApiResult<TransportRouteDto>.Failure("ROUTE_NOT_FOUND", "Transport route not found.");
            }
            return ApiResult<TransportRouteDto>.Success(_mapper.Map<TransportRouteDto>(route));
        }

        public async Task<ApiResult<TransportRouteDto>> CreateRouteAsync(CreateUpdateTransportRouteDto dto)
        {
            if (dto.DepartureLocationId == dto.DestinationLocationId)
            {
                return ApiResult<TransportRouteDto>.Failure("INVALID_LOCATIONS", "Departure and destination locations cannot be the same.");
            }

            var entity = _mapper.Map<TransportRoute>(dto);
            await _transportRepository.AddRouteAsync(entity);
            await _transportRepository.SaveChangesAsync();

            var loaded = await _transportRepository.GetRouteByIdAsync(entity.RouteId);
            return ApiResult<TransportRouteDto>.Success(_mapper.Map<TransportRouteDto>(loaded), "Transport route created successfully.");
        }

        public async Task<ApiResult<TransportRouteDto>> UpdateRouteAsync(int id, CreateUpdateTransportRouteDto dto)
        {
            if (dto.DepartureLocationId == dto.DestinationLocationId)
            {
                return ApiResult<TransportRouteDto>.Failure("INVALID_LOCATIONS", "Departure and destination locations cannot be the same.");
            }

            var entity = await _transportRepository.GetRouteByIdAsync(id);
            if (entity == null)
            {
                return ApiResult<TransportRouteDto>.Failure("ROUTE_NOT_FOUND", "Transport route not found.");
            }

            _mapper.Map(dto, entity);
            _transportRepository.UpdateRoute(entity);
            await _transportRepository.SaveChangesAsync();

            var loaded = await _transportRepository.GetRouteByIdAsync(id);
            return ApiResult<TransportRouteDto>.Success(_mapper.Map<TransportRouteDto>(loaded), "Transport route updated successfully.");
        }

        public async Task<ApiResult<bool>> DeleteRouteAsync(int id)
        {
            var entity = await _transportRepository.GetRouteByIdAsync(id);
            if (entity == null)
            {
                return ApiResult<bool>.Failure("ROUTE_NOT_FOUND", "Transport route not found.");
            }

            _transportRepository.RemoveRoute(entity);
            await _transportRepository.SaveChangesAsync();
            return ApiResult<bool>.Success(true, "Transport route deleted successfully.");
        }

        public async Task<ApiResult<PagedResult<ScheduleDto>>> GetSchedulesPagedAsync(ScheduleQueryParameters parameters)
        {
            var paged = await _transportRepository.GetSchedulesPagedAsync(parameters);
            var dtos = _mapper.Map<IReadOnlyList<ScheduleDto>>(paged.Items);
            var result = new PagedResult<ScheduleDto>(dtos, paged.TotalItems, paged.PageNumber, paged.PageSize);
            return ApiResult<PagedResult<ScheduleDto>>.Success(result);
        }

        public async Task<ApiResult<ScheduleDto>> GetScheduleByIdAsync(int id)
        {
            var schedule = await _transportRepository.GetScheduleByIdAsync(id);
            if (schedule == null)
            {
                return ApiResult<ScheduleDto>.Failure("SCHEDULE_NOT_FOUND", "Transport schedule not found.");
            }
            return ApiResult<ScheduleDto>.Success(_mapper.Map<ScheduleDto>(schedule));
        }

        public async Task<ApiResult<ScheduleDto>> CreateScheduleAsync(CreateUpdateScheduleDto dto)
        {
            var entity = _mapper.Map<Schedule>(dto);
            await _transportRepository.AddScheduleAsync(entity);
            await _transportRepository.SaveChangesAsync();

            var loaded = await _transportRepository.GetScheduleByIdAsync(entity.ScheduleId);
            return ApiResult<ScheduleDto>.Success(_mapper.Map<ScheduleDto>(loaded), "Transport schedule added successfully.");
        }

        public async Task<ApiResult<ScheduleDto>> UpdateScheduleAsync(int id, CreateUpdateScheduleDto dto)
        {
            var entity = await _transportRepository.GetScheduleByIdAsync(id);
            if (entity == null)
            {
                return ApiResult<ScheduleDto>.Failure("SCHEDULE_NOT_FOUND", "Transport schedule not found.");
            }

            _mapper.Map(dto, entity);
            _transportRepository.UpdateSchedule(entity);
            await _transportRepository.SaveChangesAsync();

            var loaded = await _transportRepository.GetScheduleByIdAsync(id);
            return ApiResult<ScheduleDto>.Success(_mapper.Map<ScheduleDto>(loaded), "Transport schedule updated successfully.");
        }

        public async Task<ApiResult<bool>> DeleteScheduleAsync(int id)
        {
            var entity = await _transportRepository.GetScheduleByIdAsync(id);
            if (entity == null)
            {
                return ApiResult<bool>.Failure("SCHEDULE_NOT_FOUND", "Transport schedule not found.");
            }

            _transportRepository.RemoveSchedule(entity);
            await _transportRepository.SaveChangesAsync();
            return ApiResult<bool>.Success(true, "Transport schedule deleted successfully.");
        }
    }
}