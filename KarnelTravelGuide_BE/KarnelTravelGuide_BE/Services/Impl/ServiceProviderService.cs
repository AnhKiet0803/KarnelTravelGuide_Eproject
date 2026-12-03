using AutoMapper;
using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.DTOs.ServiceProvider;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Repositories;
using ServiceProvider = KarnelTravelGuide_BE.Entities.ServiceProvider;

namespace KarnelTravelGuide_BE.Services.Impl
{
    public class ServiceProviderService : IServiceProviderService
    {
        private readonly IServiceProviderRepository _providerRepository;
        private readonly KarnelTravelGuideDbContext _context;
        private readonly IMapper _mapper;

        public ServiceProviderService(
            IServiceProviderRepository providerRepository,
            KarnelTravelGuideDbContext context,
            IMapper mapper)
        {
            _providerRepository = providerRepository;
            _context = context;
            _mapper = mapper;
        }

        public async Task<ApiResult<PagedResult<ServiceProviderDto>>> GetProvidersPagedAsync(ServiceProviderQueryParameters parameters)
        {
            var paged = await _providerRepository.GetProvidersPagedAsync(parameters);
            var dtos = _mapper.Map<IReadOnlyList<ServiceProviderDto>>(paged.Items);
            var result = new PagedResult<ServiceProviderDto>(dtos, paged.TotalItems, paged.PageNumber, paged.PageSize);
            return ApiResult<PagedResult<ServiceProviderDto>>.Success(result);
        }

        public async Task<ApiResult<ServiceProviderDto>> GetByIdAsync(int id)
        {
            var provider = await _providerRepository.GetProviderWithDetailsAsync(id);
            if (provider == null)
            {
                return ApiResult<ServiceProviderDto>.Failure("PROVIDER_NOT_FOUND", "Accommodation / dining provider not found.");
            }
            return ApiResult<ServiceProviderDto>.Success(_mapper.Map<ServiceProviderDto>(provider));
        }

        public async Task<ApiResult<ServiceProviderDto>> CreateAsync(CreateUpdateServiceProviderDto dto)
        {
            var entity = _mapper.Map<ServiceProvider>(dto);
            entity.CreatedAt = DateTime.UtcNow;
            await _providerRepository.AddAsync(entity);
            await _providerRepository.SaveChangesAsync();

            var loaded = await _providerRepository.GetProviderWithDetailsAsync(entity.ProviderId);
            return ApiResult<ServiceProviderDto>.Success(_mapper.Map<ServiceProviderDto>(loaded), "Provider created successfully.");
        }

        public async Task<ApiResult<ServiceProviderDto>> UpdateAsync(int id, CreateUpdateServiceProviderDto dto)
        {
            var entity = await _providerRepository.GetByIdAsync(id);
            if (entity == null)
            {
                return ApiResult<ServiceProviderDto>.Failure("PROVIDER_NOT_FOUND", "Accommodation / dining provider not found.");
            }

            _mapper.Map(dto, entity);
            _providerRepository.Update(entity);
            await _providerRepository.SaveChangesAsync();

            var loaded = await _providerRepository.GetProviderWithDetailsAsync(id);
            return ApiResult<ServiceProviderDto>.Success(_mapper.Map<ServiceProviderDto>(loaded), "Provider updated successfully.");
        }

        public async Task<ApiResult<bool>> DeleteAsync(int id)
        {
            var entity = await _providerRepository.GetByIdAsync(id);
            if (entity == null)
            {
                return ApiResult<bool>.Failure("PROVIDER_NOT_FOUND", "Accommodation / dining provider not found.");
            }

            _providerRepository.Remove(entity);
            await _providerRepository.SaveChangesAsync();
            return ApiResult<bool>.Success(true, "Provider deleted successfully.");
        }

        public async Task<ApiResult<List<RoomAvailabilityDto>>> GetAvailableRoomsAsync(int providerId, DateOnly checkIn, DateOnly checkOut)
        {
            if (checkOut <= checkIn)
            {
                return ApiResult<List<RoomAvailabilityDto>>.Failure("INVALID_DATES", "Check-out date must be after check-in date.");
            }

            var list = await _providerRepository.GetAvailableRoomsAsync(providerId, checkIn, checkOut);
            return ApiResult<List<RoomAvailabilityDto>>.Success(list);
        }

        public async Task<ApiResult<ServiceItemDto>> AddServiceItemAsync(CreateUpdateServiceItemDto dto)
        {
            var provider = await _providerRepository.GetByIdAsync(dto.ProviderId);
            if (provider == null)
            {
                return ApiResult<ServiceItemDto>.Failure("PROVIDER_NOT_FOUND", "Service provider not found.");
            }

            var item = _mapper.Map<ServiceItem>(dto);
            await _context.ServiceItems.AddAsync(item);
            await _context.SaveChangesAsync();

            return ApiResult<ServiceItemDto>.Success(_mapper.Map<ServiceItemDto>(item), "Service item added successfully.");
        }

        public async Task<ApiResult<ServiceItemDto>> UpdateServiceItemAsync(int itemId, CreateUpdateServiceItemDto dto)
        {
            var item = await _context.ServiceItems.FindAsync(itemId);
            if (item == null)
            {
                return ApiResult<ServiceItemDto>.Failure("ITEM_NOT_FOUND", "Service item not found.");
            }

            _mapper.Map(dto, item);
            _context.ServiceItems.Update(item);
            await _context.SaveChangesAsync();

            return ApiResult<ServiceItemDto>.Success(_mapper.Map<ServiceItemDto>(item), "Service item updated successfully.");
        }

        public async Task<ApiResult<bool>> DeleteServiceItemAsync(int itemId)
        {
            var item = await _context.ServiceItems.FindAsync(itemId);
            if (item == null)
            {
                return ApiResult<bool>.Failure("ITEM_NOT_FOUND", "Service item not found.");
            }

            _context.ServiceItems.Remove(item);
            await _context.SaveChangesAsync();
            return ApiResult<bool>.Success(true, "Service item deleted successfully.");
        }
    }
}