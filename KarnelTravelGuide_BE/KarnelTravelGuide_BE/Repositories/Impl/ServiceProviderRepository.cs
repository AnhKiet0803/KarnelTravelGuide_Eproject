using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.DTOs.ServiceProvider;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Models;
using ServiceProvider = KarnelTravelGuide_BE.Entities.ServiceProvider;

namespace KarnelTravelGuide_BE.Repositories.Impl
{
    public class ServiceProviderRepository : BaseRepository<ServiceProvider>, IServiceProviderRepository
    {
        public ServiceProviderRepository(KarnelTravelGuideDbContext context) : base(context)
        {
        }

        public async Task<PagedResult<ServiceProvider>> GetProvidersPagedAsync(ServiceProviderQueryParameters parameters)
        {
            var query = DbSet
                .Include(p => p.Location)
                .Include(p => p.ServiceItems)
                .AsNoTracking();

            if (!string.IsNullOrWhiteSpace(parameters.Keyword))
            {
                var kw = parameters.Keyword.Trim().ToLower();
                query = query.Where(p => p.ProviderName.ToLower().Contains(kw) ||
                                         p.Address.ToLower().Contains(kw) ||
                                         (p.ShortIntro != null && p.ShortIntro.ToLower().Contains(kw)));
            }

            if (parameters.LocationId.HasValue)
            {
                query = query.Where(p => p.LocationId == parameters.LocationId.Value);
            }

            if (!string.IsNullOrWhiteSpace(parameters.ServiceType))
            {
                query = query.Where(p => p.ServiceType.ToLower() == parameters.ServiceType.Trim().ToLower());
            }

            if (parameters.StarRating.HasValue)
            {
                query = query.Where(p => p.StarRating == parameters.StarRating.Value);
            }

            var totalItems = await query.CountAsync();

            query = parameters.SortDirection?.ToLower() == "desc"
                ? query.OrderByDescending(p => p.ProviderId)
                : query.OrderBy(p => p.ProviderId);

            var items = await query
                .Skip((parameters.Page - 1) * parameters.PageSize)
                .Take(parameters.PageSize)
                .ToListAsync();

            return new PagedResult<ServiceProvider>(items, totalItems, parameters.Page, parameters.PageSize);
        }

        public async Task<ServiceProvider?> GetProviderWithDetailsAsync(int providerId)
        {
            return await DbSet
                .Include(p => p.Location)
                .Include(p => p.ServiceItems)
                .FirstOrDefaultAsync(p => p.ProviderId == providerId);
        }

        public async Task<List<RoomAvailabilityDto>> GetAvailableRoomsAsync(int providerId, DateOnly checkIn, DateOnly checkOut)
        {
            var items = await Context.ServiceItems
                .Where(si => si.ProviderId == providerId && si.IsActive)
                .AsNoTracking()
                .ToListAsync();

            var bookedList = await Context.BookingDetails
                .Include(bd => bd.Booking)
                .Where(bd => bd.ServiceCategory == "HOTEL_ROOM"
                             && bd.ServiceItemId.HasValue
                             && bd.Booking != null
                             && bd.Booking.BookingStatus != "Cancelled"
                             && bd.CheckInDate < checkOut
                             && bd.CheckOutDate > checkIn)
                .GroupBy(bd => bd.ServiceItemId!.Value)
                .Select(g => new { ItemId = g.Key, BookedQty = g.Sum(x => x.Quantity) })
                .ToListAsync();

            var bookedMap = bookedList.ToDictionary(x => x.ItemId, x => x.BookedQty);

            return items.Select(item =>
            {
                var booked = bookedMap.TryGetValue(item.ItemId, out var qty) ? qty : 0;
                var available = Math.Max(0, item.TotalQuantity - booked);
                return new RoomAvailabilityDto
                {
                    ItemId = item.ItemId,
                    ItemName = item.ItemName,
                    Description = item.Description,
                    Capacity = item.Capacity,
                    BasePrice = item.BasePrice,
                    TotalQuantity = item.TotalQuantity,
                    BookedRooms = booked,
                    AvailableRooms = available
                };
            }).ToList();
        }
    }
}