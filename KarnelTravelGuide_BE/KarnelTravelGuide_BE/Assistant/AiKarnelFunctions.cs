using KarnelTravelGuide_BE.Data;
using Microsoft.EntityFrameworkCore;

namespace KarnelTravelGuide_BE.Assistant;

public sealed class AiKarnelFunctions(KarnelTravelGuideDbContext db)
{
    public async Task<object> SearchToursAsync(
        string? keyword, string? destination, decimal? maxPriceUsd, string? departureDate = null, CancellationToken ct = default)
    {
        var today = DateOnly.FromDateTime(DateTime.Now);
        DateOnly? requestedDate = TryParseDate(departureDate);

        var baseQuery = db.TourPackages
            .AsNoTracking()
            .Where(t => t.IsActive &&
                        t.Departures.Any(d => d.DepartureDate >= today && d.MaxSlots > d.BookedSlots && d.Status != "Sold Out"));

        if (!string.IsNullOrWhiteSpace(keyword))
        {
            var kw = keyword.Trim();
            baseQuery = baseQuery.Where(t =>
                t.TourName.Contains(kw) ||
                (t.ShortIntro != null && t.ShortIntro.Contains(kw)) ||
                (t.OverviewDescription != null && t.OverviewDescription.Contains(kw)));
        }

        if (!string.IsNullOrWhiteSpace(destination))
        {
            var dest = destination.Trim();
            baseQuery = baseQuery.Where(t =>
                t.TourName.Contains(dest) ||
                (t.ShortIntro != null && t.ShortIntro.Contains(dest)) ||
                (t.DestinationLocation != null && t.DestinationLocation.LocationName.Contains(dest)) ||
                t.TourSpots.Any(ts => ts.Spot != null && ts.Spot.SpotName.Contains(dest)));
        }

        if (maxPriceUsd is > 0)
            baseQuery = baseQuery.Where(t => t.StandardPrice <= maxPriceUsd.Value);

        var query = baseQuery;
        var exactDateMatched = true;
        if (requestedDate.HasValue)
        {
            if (requestedDate.Value < today)
            {
                return new
                {
                    count = 0,
                    exactDateMatched = false,
                    requestedDate = requestedDate.Value.ToString("yyyy-MM-dd"),
                    note = $"The requested date ({requestedDate.Value:yyyy-MM-dd}) is in the past. Today is {today:yyyy-MM-dd}.",
                    tours = Array.Empty<object>()
                };
            }

            var exactQuery = baseQuery.Where(t =>
                t.Departures.Any(d => d.DepartureDate == requestedDate.Value && d.MaxSlots > d.BookedSlots && d.Status != "Sold Out"));
            if (await exactQuery.AnyAsync(ct))
            {
                query = exactQuery;
            }
            else
            {
                exactDateMatched = false;
            }
        }

        var items = await query
            .OrderBy(t => t.StandardPrice)
            .Take(5)
            .Select(t => new
            {
                t.TourId,
                t.TourCode,
                t.TourName,
                t.DurationDays,
                t.DurationLabel,
                DepartureCity = t.DepartureLocation != null ? t.DepartureLocation.LocationName : null,
                Destination = t.DestinationLocation != null ? t.DestinationLocation.LocationName : null,
                BasePriceUsd = t.StandardPrice,
                UpcomingDepartures = t.Departures
                    .Where(d => d.DepartureDate >= today && d.MaxSlots > d.BookedSlots && d.Status != "Sold Out")
                    .OrderBy(d => d.DepartureDate)
                    .Take(5)
                    .Select(d => new
                    {
                        DepartureDate = d.DepartureDate.ToString("yyyy-MM-dd"),
                        ReturnDate = d.ReturnDate.ToString("yyyy-MM-dd"),
                        AvailableSeats = d.MaxSlots - d.BookedSlots,
                        PriceUsd = d.PriceOverride ?? t.StandardPrice
                    })
                    .ToList()
            })
            .ToListAsync(ct);

        return new
        {
            count = items.Count,
            requestedDate = requestedDate?.ToString("yyyy-MM-dd"),
            exactDateMatched,
            tours = items
        };
    }

    public async Task<object> SearchStaysAndDiningAsync(
        string? location, string? serviceType, decimal? maxPriceUsd, int? minStarRating, CancellationToken ct)
    {
        var query = db.ServiceProviders
            .AsNoTracking()
            .Where(p => p.IsActive);

        if (!string.IsNullOrWhiteSpace(serviceType))
        {
            var st = serviceType.Trim();
            query = query.Where(p => p.ServiceType == st);
        }

        if (!string.IsNullOrWhiteSpace(location))
        {
            var loc = location.Trim();
            query = query.Where(p =>
                p.Address.Contains(loc) ||
                p.ProviderName.Contains(loc) ||
                (p.Location != null && p.Location.LocationName.Contains(loc)));
        }

        if (minStarRating is >= 1 and <= 5)
            query = query.Where(p => p.StarRating >= minStarRating.Value);

        if (maxPriceUsd is > 0)
            query = query.Where(p =>
                (p.MinPrice != null && p.MinPrice <= maxPriceUsd.Value) ||
                p.ServiceItems.Any(r => r.BasePrice <= maxPriceUsd.Value));

        var items = await query
            .OrderByDescending(p => p.StarRating)
            .Take(5)
            .Select(p => new
            {
                p.ProviderId,
                p.ProviderName,
                ProviderType = p.ServiceType,
                City = p.Location != null ? p.Location.LocationName : p.Address,
                StarRating = p.StarRating ?? 4,
                RoomsOrMenus = p.ServiceItems
                    .Where(r => r.IsActive)
                    .OrderBy(r => r.BasePrice)
                    .Take(3)
                    .Select(r => new
                    {
                        ServiceItemId = r.ItemId,
                        r.ItemName,
                        PriceUsd = r.BasePrice,
                        AvailableQuantity = r.TotalQuantity,
                        MaxCapacity = r.Capacity
                    })
                    .ToList()
            })
            .ToListAsync(ct);

        return new { count = items.Count, providers = items };
    }

    public async Task<object> SearchTransportSchedulesAsync(
        string? fromLocation, string? toLocation, string? departureDate = null, CancellationToken ct = default)
    {
        var nowLocal = DateTime.Now;
        var today = DateOnly.FromDateTime(nowLocal);
        var nowTime = TimeOnly.FromDateTime(nowLocal);
        DateOnly? requestedDate = TryParseDate(departureDate);

        if (requestedDate.HasValue && requestedDate.Value < today)
        {
            return new
            {
                count = 0,
                exactDateMatched = false,
                requestedDate = requestedDate.Value.ToString("yyyy-MM-dd"),
                note = $"The requested travel date ({requestedDate.Value:yyyy-MM-dd}) is in the past. Today is {today:yyyy-MM-dd}.",
                schedules = Array.Empty<object>()
            };
        }

        var baseQuery = db.Schedules
            .AsNoTracking()
            .Where(s => s.Status == "Available" &&
                        s.AvailableSeats > 0 &&
                        (s.DepartureDate > today || (s.DepartureDate == today && s.DepartureTime >= nowTime)));

        if (!string.IsNullOrWhiteSpace(fromLocation))
        {
            var from = fromLocation.Trim();
            baseQuery = baseQuery.Where(s =>
                (s.Route != null && s.Route.DepartureLocation != null && s.Route.DepartureLocation.LocationName.Contains(from)) ||
                s.PickupPoint.Contains(from));
        }

        if (!string.IsNullOrWhiteSpace(toLocation))
        {
            var to = toLocation.Trim();
            baseQuery = baseQuery.Where(s =>
                (s.Route != null && s.Route.DestinationLocation != null && s.Route.DestinationLocation.LocationName.Contains(to)) ||
                s.DropoffPoint.Contains(to));
        }

        var query = baseQuery;
        var exactDateMatched = true;
        if (requestedDate.HasValue)
        {
            var exactQuery = baseQuery.Where(s => s.DepartureDate == requestedDate.Value);
            if (await exactQuery.AnyAsync(ct))
            {
                query = exactQuery;
            }
            else
            {
                exactDateMatched = false;
            }
        }

        var items = await query
            .OrderBy(s => s.DepartureDate)
            .ThenBy(s => s.DepartureTime)
            .ThenBy(s => s.TicketPrice)
            .Take(6)
            .Select(s => new
            {
                s.ScheduleId,
                From = s.Route != null && s.Route.DepartureLocation != null
                    ? s.Route.DepartureLocation.LocationName
                    : s.PickupPoint,
                To = s.Route != null && s.Route.DestinationLocation != null
                    ? s.Route.DestinationLocation.LocationName
                    : s.DropoffPoint,
                VehicleType = s.Vehicle != null ? s.Vehicle.VehicleType : "Limousine",
                VehicleName = s.Vehicle != null ? s.Vehicle.VehicleName : "Karnel Express",
                DepartureDate = s.DepartureDate.ToString("yyyy-MM-dd"),
                DepartureTime = s.DepartureTime.ToString("HH:mm"),
                ArrivalTime = s.ArrivalTime.HasValue ? s.ArrivalTime.Value.ToString("HH:mm") : null,
                s.PickupPoint,
                s.DropoffPoint,
                PriceUsd = s.TicketPrice,
                s.AvailableSeats
            })
            .ToListAsync(ct);

        return new
        {
            count = items.Count,
            requestedDate = requestedDate?.ToString("yyyy-MM-dd"),
            exactDateMatched,
            schedules = items
        };
    }

    public async Task<object> SearchTouristSpotsAsync(
        string? location, string? keyword, CancellationToken ct)
    {
        var query = db.TouristSpots.AsNoTracking().AsQueryable();

        if (!string.IsNullOrWhiteSpace(location))
        {
            var loc = location.Trim();
            query = query.Where(s =>
                s.SpotName.Contains(loc) ||
                (s.AddressDetail != null && s.AddressDetail.Contains(loc)) ||
                (s.Location != null && (s.Location.LocationName.Contains(loc) || s.Location.Region.Contains(loc))));
        }

        if (!string.IsNullOrWhiteSpace(keyword))
        {
            var kw = keyword.Trim();
            query = query.Where(s =>
                s.SpotName.Contains(kw) ||
                (s.ShortSummary != null && s.ShortSummary.Contains(kw)));
        }

        var spots = await query
            .Take(5)
            .Select(s => new
            {
                s.SpotId,
                s.SpotName,
                Location = s.Location != null ? s.Location.LocationName : null,
                Region = s.Location != null ? s.Location.Region : null,
                s.AddressDetail,
                s.OpeningHours,
                s.TicketPriceInfo
            })
            .ToListAsync(ct);

        return new { count = spots.Count, spots };
    }

    public async Task<object> GetActivePromotionsAsync(CancellationToken ct)
    {
        var now = DateTime.Now;
        var promos = await db.Promotions
            .AsNoTracking()
            .Where(p => p.IsActive && p.EndDate >= now && (!p.MaxUsageSlots.HasValue || p.UsedSlots < p.MaxUsageSlots.Value))
            .OrderByDescending(p => p.DiscountValue)
            .Take(5)
            .Select(p => new
            {
                p.PromotionId,
                p.PromoCode,
                PromoTitle = p.Title,
                p.DiscountType,
                DiscountPercentage = p.DiscountValue,
                ApplicableServiceType = p.Targets.Select(t => t.TargetType).FirstOrDefault() ?? "ALL",
                ValidUntil = p.EndDate.ToString("yyyy-MM-dd")
            })
            .ToListAsync(ct);

        return new { count = promos.Count, promotions = promos };
    }

    public async Task<object> GetMyBookingsAsync(int? customerId, int days, CancellationToken ct)
    {
        if (customerId is null)
            return new { error = "You are not logged in. Please log in or provide your booking code to look up your reservation." };

        days = Math.Clamp(days <= 0 ? 60 : days, 1, 180);
        var since = DateTime.Now.AddDays(-days);

        var bookings = await db.Bookings
            .AsNoTracking()
            .Where(b => b.UserId == customerId.Value && b.CreatedAt >= since)
            .OrderByDescending(b => b.CreatedAt)
            .Take(5)
            .Select(b => new
            {
                b.BookingCode,
                b.BookingType,
                ServiceStartDate = b.ServiceStartDate.ToString("yyyy-MM-dd"),
                BookingDate = b.CreatedAt.ToString("yyyy-MM-dd HH:mm"),
                Status = b.BookingStatus,
                b.PaymentMethod,
                b.PaymentStatus,
                FinalAmount = b.TotalAmount,
                Items = b.BookingDetails.Select(d => new
                {
                    ServiceType = d.ServiceCategory,
                    d.Quantity,
                    d.UnitPrice,
                    TourName = d.Departure != null && d.Departure.Tour != null ? d.Departure.Tour.TourName : null,
                    Duration = d.Departure != null && d.Departure.Tour != null ? d.Departure.Tour.DurationLabel : null,
                    DepartureDate = d.Departure != null
                        ? d.Departure.DepartureDate.ToString("yyyy-MM-dd")
                        : (d.Schedule != null ? d.Schedule.DepartureDate.ToString("yyyy-MM-dd") : null),
                    ReturnDate = d.Departure != null ? d.Departure.ReturnDate.ToString("yyyy-MM-dd") : null,
                    RouteName = d.Schedule != null && d.Schedule.Route != null && d.Schedule.Route.DepartureLocation != null && d.Schedule.Route.DestinationLocation != null
                        ? d.Schedule.Route.DepartureLocation.LocationName + " - " + d.Schedule.Route.DestinationLocation.LocationName
                        : null,
                    DepartureTime = d.Schedule != null ? d.Schedule.DepartureTime.ToString("HH:mm") : null,
                    ProviderName = d.ServiceItem != null && d.ServiceItem.Provider != null ? d.ServiceItem.Provider.ProviderName : null,
                    StayItem = d.ServiceItem != null ? d.ServiceItem.ItemName : null,
                    CheckIn = d.CheckInDate.HasValue ? d.CheckInDate.Value.ToString("yyyy-MM-dd") : null,
                    CheckOut = d.CheckOutDate.HasValue ? d.CheckOutDate.Value.ToString("yyyy-MM-dd") : null
                }).ToList()
            })
            .ToListAsync(ct);

        return new { count = bookings.Count, bookings };
    }

    public async Task<object> LookupBookingByCodeAsync(
        string bookingCode, int? customerId, CancellationToken ct)
    {
        if (string.IsNullOrWhiteSpace(bookingCode))
            return new { error = "Please provide the booking code." };

        var code = bookingCode.Trim().ToUpper();
        var booking = await db.Bookings
            .AsNoTracking()
            .Where(b => b.BookingCode.ToUpper() == code)
            .Select(b => new
            {
                b.UserId,
                b.BookingCode,
                b.BookingType,
                ServiceStartDate = b.ServiceStartDate.ToString("yyyy-MM-dd"),
                BookingDate = b.CreatedAt.ToString("yyyy-MM-dd HH:mm"),
                Status = b.BookingStatus,
                b.PaymentMethod,
                b.PaymentStatus,
                b.SubtotalAmount,
                b.DiscountAmount,
                FinalAmount = b.TotalAmount,
                ContactName = b.CustomerName,
                b.Notes,
                Items = b.BookingDetails.Select(d => new
                {
                    ServiceType = d.ServiceCategory,
                    d.Quantity,
                    d.UnitPrice,
                    TourName = d.Departure != null && d.Departure.Tour != null ? d.Departure.Tour.TourName : null,
                    Duration = d.Departure != null && d.Departure.Tour != null ? d.Departure.Tour.DurationLabel : null,
                    DepartureDate = d.Departure != null
                        ? d.Departure.DepartureDate.ToString("yyyy-MM-dd")
                        : (d.Schedule != null ? d.Schedule.DepartureDate.ToString("yyyy-MM-dd") : null),
                    ReturnDate = d.Departure != null ? d.Departure.ReturnDate.ToString("yyyy-MM-dd") : null,
                    Itineraries = d.Departure != null && d.Departure.Tour != null
                        ? d.Departure.Tour.Itineraries
                            .OrderBy(it => it.DayNumber)
                            .Select(it => new
                            {
                                it.DayNumber,
                                it.Title,
                                it.MealsIncluded
                            })
                            .ToList()
                        : null,
                    RouteName = d.Schedule != null && d.Schedule.Route != null && d.Schedule.Route.DepartureLocation != null && d.Schedule.Route.DestinationLocation != null
                        ? d.Schedule.Route.DepartureLocation.LocationName + " - " + d.Schedule.Route.DestinationLocation.LocationName
                        : null,
                    VehicleName = d.Schedule != null && d.Schedule.Vehicle != null ? d.Schedule.Vehicle.VehicleName : null,
                    DepartureTime = d.Schedule != null ? d.Schedule.DepartureTime.ToString("HH:mm") : null,
                    PickupPoint = d.Schedule != null ? d.Schedule.PickupPoint : null,
                    DropoffPoint = d.Schedule != null ? d.Schedule.DropoffPoint : null,
                    ProviderName = d.ServiceItem != null && d.ServiceItem.Provider != null ? d.ServiceItem.Provider.ProviderName : null,
                    StayItem = d.ServiceItem != null ? d.ServiceItem.ItemName : null,
                    CheckIn = d.CheckInDate.HasValue ? d.CheckInDate.Value.ToString("yyyy-MM-dd") : null,
                    CheckOut = d.CheckOutDate.HasValue ? d.CheckOutDate.Value.ToString("yyyy-MM-dd") : null
                }).ToList()
            })
            .FirstOrDefaultAsync(ct);

        if (booking is null)
            return new { error = $"No booking found with the code {code}." };

        if (customerId is not null && booking.UserId is not null && booking.UserId != customerId.Value)
            return new { error = "This booking does not belong to the account you are currently logged into." };

        return new
        {
            booking.BookingCode,
            booking.BookingType,
            booking.ServiceStartDate,
            booking.BookingDate,
            booking.Status,
            booking.PaymentMethod,
            booking.PaymentStatus,
            booking.FinalAmount,
            booking.ContactName,
            booking.Notes,
            booking.Items
        };
    }

    private static DateOnly? TryParseDate(string? raw)
    {
        if (string.IsNullOrWhiteSpace(raw)) return null;
        return DateOnly.TryParse(raw.Trim(), out var d) ? d : null;
    }
}
