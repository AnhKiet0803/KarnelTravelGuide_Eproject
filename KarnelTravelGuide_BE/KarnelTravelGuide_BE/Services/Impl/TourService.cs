using AutoMapper;
using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.DTOs.Tour;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Repositories;

namespace KarnelTravelGuide_BE.Services.Impl
{
    public class TourService : ITourService
    {
        private readonly ITourPackageRepository _tourRepository;
        private readonly KarnelTravelGuideDbContext _context;
        private readonly IMapper _mapper;

        public TourService(
            ITourPackageRepository tourRepository,
            KarnelTravelGuideDbContext context,
            IMapper mapper)
        {
            _tourRepository = tourRepository;
            _context = context;
            _mapper = mapper;
        }

        public async Task<ApiResult<PagedResult<TourPackageDto>>> GetToursPagedAsync(TourQueryParameters parameters)
        {
            var paged = await _tourRepository.GetToursPagedAsync(parameters);
            var dtos = _mapper.Map<List<TourPackageDto>>(paged.Items);

            // Populate effective price info from view
            var effPrices = await _tourRepository.GetEffectivePricesAsync();
            var priceMap = effPrices.ToDictionary(p => p.TourId);

            foreach (var dto in dtos)
            {
                if (priceMap.TryGetValue(dto.TourId, out var eff))
                {
                    dto.EffectivePrice = eff.EffectivePrice;
                    dto.IsOnSale = eff.IsOnSale;
                    dto.PromotionTitle = eff.PromotionTitle;
                }
                else
                {
                    dto.EffectivePrice = dto.StandardPrice;
                    dto.IsOnSale = false;
                }
            }

            if (parameters.IsOnSale.HasValue)
            {
                dtos = dtos.Where(d => d.IsOnSale == parameters.IsOnSale.Value).ToList();
            }

            var result = new PagedResult<TourPackageDto>(dtos, paged.TotalItems, paged.PageNumber, paged.PageSize);
            return ApiResult<PagedResult<TourPackageDto>>.Success(result);
        }

        public async Task<ApiResult<TourPackageDto>> GetTourDetailAsync(int tourId)
        {
            var tour = await _tourRepository.GetTourDetailAsync(tourId);
            if (tour == null)
            {
                return ApiResult<TourPackageDto>.Failure("TOUR_NOT_FOUND", "Tour package not found.");
            }

            var dto = _mapper.Map<TourPackageDto>(tour);
            var eff = await _tourRepository.GetEffectivePriceByTourIdAsync(tourId);
            if (eff != null)
            {
                dto.EffectivePrice = eff.EffectivePrice;
                dto.IsOnSale = eff.IsOnSale;
                dto.PromotionTitle = eff.PromotionTitle;
            }
            else
            {
                dto.EffectivePrice = dto.StandardPrice;
                dto.IsOnSale = false;
            }

            return ApiResult<TourPackageDto>.Success(dto);
        }

        public async Task<ApiResult<TourPackageDto>> GetTourByCodeAsync(string tourCode)
        {
            var tour = await _tourRepository.GetTourByCodeAsync(tourCode);
            if (tour == null)
            {
                return ApiResult<TourPackageDto>.Failure("TOUR_NOT_FOUND", "Tour package not found.");
            }

            return await GetTourDetailAsync(tour.TourId);
        }

        public async Task<ApiResult<TourPackageDto>> CreateTourAsync(CreateUpdateTourPackageDto dto)
        {
            var existing = await _tourRepository.GetTourByCodeAsync(dto.TourCode);
            if (existing != null)
            {
                return ApiResult<TourPackageDto>.Failure("DUPLICATE_CODE", "Tour code already exists in the system.");
            }

            var entity = _mapper.Map<TourPackage>(dto);
            entity.CreatedAt = DateTime.UtcNow;

            await _tourRepository.AddAsync(entity);
            await _tourRepository.SaveChangesAsync();

            // Add Itineraries if provided
            if (dto.Itineraries != null && dto.Itineraries.Any())
            {
                foreach (var itinDto in dto.Itineraries)
                {
                    var itin = _mapper.Map<TourItinerary>(itinDto);
                    itin.TourId = entity.TourId;
                    await _context.TourItineraries.AddAsync(itin);
                }
            }

            // Add Spots if provided
            if (dto.SpotIds != null && dto.SpotIds.Any())
            {
                int day = 1;
                foreach (var spotId in dto.SpotIds)
                {
                    await _context.TourSpots.AddAsync(new TourSpot
                    {
                        TourId = entity.TourId,
                        SpotId = spotId,
                        VisitDay = day++
                    });
                }
            }

            await _context.SaveChangesAsync();
            return await GetTourDetailAsync(entity.TourId);
        }

        public async Task<ApiResult<TourPackageDto>> UpdateTourAsync(int tourId, CreateUpdateTourPackageDto dto)
        {
            var entity = await _tourRepository.GetTourDetailAsync(tourId);
            if (entity == null)
            {
                return ApiResult<TourPackageDto>.Failure("TOUR_NOT_FOUND", "Tour package not found.");
            }

            _mapper.Map(dto, entity);
            _tourRepository.Update(entity);
            await _tourRepository.SaveChangesAsync();

            return await GetTourDetailAsync(tourId);
        }

        public async Task<ApiResult<bool>> DeleteTourAsync(int tourId)
        {
            var entity = await _tourRepository.GetByIdAsync(tourId);
            if (entity == null)
            {
                return ApiResult<bool>.Failure("TOUR_NOT_FOUND", "Tour package not found.");
            }

            _tourRepository.Remove(entity);
            await _tourRepository.SaveChangesAsync();
            return ApiResult<bool>.Success(true, "Tour package deleted successfully.");
        }

        public async Task<ApiResult<List<TourDepartureDto>>> GetDeparturesAsync(int tourId)
        {
            var list = await _tourRepository.GetDeparturesByTourIdAsync(tourId);
            return ApiResult<List<TourDepartureDto>>.Success(_mapper.Map<List<TourDepartureDto>>(list));
        }

        public async Task<ApiResult<TourDepartureDto>> AddDepartureAsync(CreateTourDepartureDto dto)
        {
            var departure = _mapper.Map<TourDeparture>(dto);
            await _tourRepository.AddDepartureAsync(departure);
            await _tourRepository.SaveChangesAsync();

            return ApiResult<TourDepartureDto>.Success(_mapper.Map<TourDepartureDto>(departure), "Departure schedule added successfully.");
        }

        public async Task<ApiResult<TourDepartureDto>> UpdateDepartureAsync(int departureId, CreateTourDepartureDto dto)
        {
            var departure = await _tourRepository.GetDepartureByIdAsync(departureId);
            if (departure == null)
            {
                return ApiResult<TourDepartureDto>.Failure("DEPARTURE_NOT_FOUND", "Departure schedule not found.");
            }

            _mapper.Map(dto, departure);
            _tourRepository.UpdateDeparture(departure);
            await _tourRepository.SaveChangesAsync();

            return ApiResult<TourDepartureDto>.Success(_mapper.Map<TourDepartureDto>(departure), "Departure schedule updated successfully.");
        }

        public async Task<ApiResult<List<TourEffectivePriceDto>>> GetEffectivePricesAsync()
        {
            var list = await _tourRepository.GetEffectivePricesAsync();
            return ApiResult<List<TourEffectivePriceDto>>.Success(_mapper.Map<List<TourEffectivePriceDto>>(list));
        }
    }
}