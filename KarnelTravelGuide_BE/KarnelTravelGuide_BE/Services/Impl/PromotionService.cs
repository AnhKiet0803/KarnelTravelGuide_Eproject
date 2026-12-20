using AutoMapper;
using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.DTOs.Promotion;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Repositories;

namespace KarnelTravelGuide_BE.Services.Impl
{
    public class PromotionService : IPromotionService
    {
        private readonly IPromotionRepository _promotionRepository;
        private readonly KarnelTravelGuideDbContext _context;
        private readonly IMapper _mapper;

        public PromotionService(
            IPromotionRepository promotionRepository,
            KarnelTravelGuideDbContext context,
            IMapper mapper)
        {
            _promotionRepository = promotionRepository;
            _context = context;
            _mapper = mapper;
        }

        public async Task<ApiResult<List<PromotionDto>>> GetAllAsync()
        {
            var list = await _context.Promotions
                .Include(p => p.Targets)
                .AsNoTracking()
                .ToListAsync();
            return ApiResult<List<PromotionDto>>.Success(_mapper.Map<List<PromotionDto>>(list));
        }

        public async Task<ApiResult<PromotionDto>> GetByIdAsync(int id)
        {
            var item = await _promotionRepository.GetPromotionWithTargetsAsync(id);
            if (item == null)
            {
                return ApiResult<PromotionDto>.Failure("PROMO_NOT_FOUND", "Promotion not found.");
            }
            return ApiResult<PromotionDto>.Success(_mapper.Map<PromotionDto>(item));
        }

        public async Task<ApiResult<PromotionDto>> CreateAsync(CreateUpdatePromotionDto dto)
        {
            if (dto.EndDate <= dto.StartDate)
            {
                return ApiResult<PromotionDto>.Failure("INVALID_DATES", "End date must be after start date.");
            }

            if (await PromoCodeTakenAsync(dto.PromoCode, null))
            {
                return ApiResult<PromotionDto>.Failure("PROMO_CODE_EXISTS", "This promo code already exists.");
            }

            var entity = _mapper.Map<Promotion>(dto);
            await _promotionRepository.AddAsync(entity);
            await _promotionRepository.SaveChangesAsync();

            if (dto.Targets != null && dto.Targets.Any())
            {
                foreach (var t in DistinctTargets(dto.Targets))
                {
                    await _context.PromotionTargets.AddAsync(new PromotionTarget
                    {
                        PromotionId = entity.PromotionId,
                        TargetType = t.TargetType,
                        TargetEntityId = t.TargetEntityId
                    });
                }
                await _context.SaveChangesAsync();
            }

            var loaded = await _promotionRepository.GetPromotionWithTargetsAsync(entity.PromotionId);
            return ApiResult<PromotionDto>.Success(_mapper.Map<PromotionDto>(loaded), "Promotion created successfully.");
        }

        public async Task<ApiResult<PromotionDto>> UpdateAsync(int id, CreateUpdatePromotionDto dto)
        {
            if (dto.EndDate <= dto.StartDate)
            {
                return ApiResult<PromotionDto>.Failure("INVALID_DATES", "End date must be after start date.");
            }

            var entity = await _promotionRepository.GetPromotionWithTargetsAsync(id);
            if (entity == null)
            {
                return ApiResult<PromotionDto>.Failure("PROMO_NOT_FOUND", "Promotion not found.");
            }

            if (await PromoCodeTakenAsync(dto.PromoCode, id))
            {
                return ApiResult<PromotionDto>.Failure("PROMO_CODE_EXISTS", "This promo code already exists.");
            }

            _mapper.Map(dto, entity);
            _promotionRepository.Update(entity);

            // Update targets if provided
            if (dto.Targets != null)
            {
                _context.PromotionTargets.RemoveRange(entity.Targets);
                foreach (var t in DistinctTargets(dto.Targets))
                {
                    await _context.PromotionTargets.AddAsync(new PromotionTarget
                    {
                        PromotionId = entity.PromotionId,
                        TargetType = t.TargetType,
                        TargetEntityId = t.TargetEntityId
                    });
                }
            }

            await _context.SaveChangesAsync();

            var loaded = await _promotionRepository.GetPromotionWithTargetsAsync(id);
            return ApiResult<PromotionDto>.Success(_mapper.Map<PromotionDto>(loaded), "Promotion updated successfully.");
        }

        // Promo codes are matched case-insensitively at checkout, so they must be unique.
        private async Task<bool> PromoCodeTakenAsync(string? promoCode, int? excludeId)
        {
            if (string.IsNullOrWhiteSpace(promoCode)) return false;
            var normalized = promoCode.Trim().ToUpper();
            return await _context.Promotions.AnyAsync(p =>
                p.PromoCode != null && p.PromoCode.ToUpper() == normalized &&
                (!excludeId.HasValue || p.PromotionId != excludeId.Value));
        }

        // Same target sent twice (e.g. TOUR 7, TOUR 7) must be stored once.
        private static IEnumerable<PromotionTargetDto> DistinctTargets(IEnumerable<PromotionTargetDto> targets) =>
            targets.DistinctBy(t => ((t.TargetType ?? string.Empty).Trim().ToUpperInvariant(), t.TargetEntityId));

        public async Task<ApiResult<bool>> DeleteAsync(int id)
        {
            var entity = await _promotionRepository.GetByIdAsync(id);
            if (entity == null)
            {
                return ApiResult<bool>.Failure("PROMO_NOT_FOUND", "Promotion not found.");
            }

            _promotionRepository.Remove(entity);
            await _promotionRepository.SaveChangesAsync();
            return ApiResult<bool>.Success(true, "Promotion deleted successfully.");
        }

        public async Task<ApiResult<CheckPromoResponse>> CheckPromoAsync(CheckPromoRequest request)
        {
            var promo = await _promotionRepository.GetByPromoCodeAsync(request.PromoCode);
            if (promo == null)
            {
                return ApiResult<CheckPromoResponse>.Failure("PROMO_INVALID", "Invalid, expired, or fully redeemed promo code.");
            }

            // Check target eligibility
            if (promo.Targets.Any())
            {
                var matchesTarget = promo.Targets.Any(t =>
                    t.TargetType == "ALL" ||
                    (t.TargetType == request.TargetType && (!t.TargetEntityId.HasValue || t.TargetEntityId == request.TargetEntityId)));

                if (!matchesTarget)
                {
                    return ApiResult<CheckPromoResponse>.Failure("PROMO_NOT_APPLICABLE", "This promo code is not applicable to this service.");
                }
            }

            decimal discountAmount = 0;
            if (promo.DiscountType == "PERCENT")
            {
                discountAmount = Math.Round(request.OrderAmount * (promo.DiscountValue / 100m), 2);
            }
            else // FIXED_AMOUNT in USD
            {
                discountAmount = Math.Min(request.OrderAmount, promo.DiscountValue);
            }

            var finalAmount = Math.Max(0, request.OrderAmount - discountAmount);

            var response = new CheckPromoResponse
            {
                IsValid = true,
                Message = "Promo code applied successfully.",
                PromotionId = promo.PromotionId,
                PromoCode = promo.PromoCode,
                Title = promo.Title,
                DiscountType = promo.DiscountType,
                DiscountValue = promo.DiscountValue,
                DiscountAmount = discountAmount,
                FinalAmount = finalAmount
            };

            return ApiResult<CheckPromoResponse>.Success(response);
        }
    }
}