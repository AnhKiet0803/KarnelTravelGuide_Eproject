using KarnelTravelGuide_BE.Data;
using Microsoft.EntityFrameworkCore;

namespace KarnelTravelGuide_BE.Recommendations;

public sealed class AiTravelerProfileBuilder(KarnelTravelGuideDbContext db)
{
    public async Task<TravelerProfile> BuildAsync(
        int? customerId,
        IReadOnlyList<RecentViewItemInput> clientRecentViews,
        CancellationToken ct = default)
    {
        var bookedKeys = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        var bookedBriefs = new List<ExperienceBrief>();

        if (customerId is not null)
        {
            var bookedTours = await db.BookingDetails
                .AsNoTracking()
                .Where(d => d.Booking != null
                         && d.Booking.UserId == customerId
                         && d.Booking.BookingStatus != "Cancelled"
                         && d.DepartureId != null
                         && d.Departure != null
                         && d.Departure.Tour != null)
                .OrderByDescending(d => d.Booking!.CreatedAt)
                .Select(d => new
                {
                    Tour = d.Departure!.Tour!,
                    LocationName = d.Departure!.Tour!.DestinationLocation != null
                        ? d.Departure.Tour.DestinationLocation.LocationName
                        : "Vietnam"
                })
                .Take(10)
                .ToListAsync(ct);

            foreach (var item in bookedTours)
            {
                var t = item.Tour;
                var key = $"TOUR_{t.TourId}";
                if (bookedKeys.Add(key))
                {
                    bookedBriefs.Add(new ExperienceBrief(
                        key,
                        "TOUR",
                        t.TourId,
                        t.TourName,
                        t.DestinationLocationId,
                        item.LocationName,
                        "Guided Tour",
                        t.StandardPrice,
                        t.DurationLabel,
                        t.ThumbnailUrl));
                }
            }

            var bookedStays = await db.BookingDetails
                .AsNoTracking()
                .Where(d => d.Booking != null
                         && d.Booking.UserId == customerId
                         && d.Booking.BookingStatus != "Cancelled"
                         && d.ServiceItemId != null
                         && d.ServiceItem != null
                         && d.ServiceItem.Provider != null)
                .OrderByDescending(d => d.Booking!.CreatedAt)
                .Select(d => new
                {
                    Provider = d.ServiceItem!.Provider!,
                    Price = d.UnitPrice,
                    LocationName = d.ServiceItem!.Provider!.Location != null
                        ? d.ServiceItem.Provider.Location.LocationName
                        : d.ServiceItem.Provider.Address
                })
                .Take(10)
                .ToListAsync(ct);

            foreach (var s in bookedStays)
            {
                var key = $"PROVIDER_{s.Provider.ProviderId}";
                if (bookedKeys.Add(key))
                {
                    bookedBriefs.Add(new ExperienceBrief(
                        key,
                        "PROVIDER",
                        s.Provider.ProviderId,
                        s.Provider.ProviderName,
                        s.Provider.LocationId,
                        s.LocationName,
                        s.Provider.ServiceType,
                        s.Price,
                        s.Provider.StarRating.HasValue ? $"{s.Provider.StarRating}★ {s.Provider.ServiceType}" : s.Provider.ServiceType,
                        s.Provider.ThumbnailUrl));
                }
            }
        }

        // Gom lịch sử xem từ DB + localStorage client
        var recentInputs = new List<(string Type, int Id)>();
        if (customerId is not null)
        {
            var dbViews = await db.UserExperienceViews
                .AsNoTracking()
                .Where(v => v.UserId == customerId)
                .OrderByDescending(v => v.ViewedAt)
                .Take(15)
                .Select(v => new { v.ItemType, v.ItemId })
                .ToListAsync(ct);

            recentInputs.AddRange(dbViews.Select(v => (v.ItemType.ToUpperInvariant(), v.ItemId)));
        }

        foreach (var cv in clientRecentViews.Take(15))
        {
            if (!string.IsNullOrWhiteSpace(cv.ItemType) && cv.ItemId > 0)
                recentInputs.Add((cv.ItemType.ToUpperInvariant(), cv.ItemId));
        }

        var viewedBriefs = await LoadBriefsByKeysAsync(recentInputs.Distinct().Take(12).ToList(), ct);

        var allInteractions = bookedBriefs.Concat(viewedBriefs).ToList();
        var pricedItems = allInteractions.Where(x => x.PriceUsd > 0).ToList();
        decimal? avgSpend = pricedItems.Count > 0
            ? Math.Round(pricedItems.Average(x => x.PriceUsd), 2)
            : null;

        return new TravelerProfile(bookedBriefs, viewedBriefs, avgSpend);
    }

    public async Task<List<ExperienceBrief>> GetCandidatesAsync(
        TravelerProfile profile,
        int maxCount,
        CancellationToken ct = default)
    {
        var bookedKeys = profile.Booked.Select(b => b.Key).ToHashSet(StringComparer.OrdinalIgnoreCase);

        var tourCandidates = await db.TourPackages
            .AsNoTracking()
            .Where(t => t.IsActive)
            .OrderByDescending(t => t.IsFeatured)
            .ThenByDescending(t => t.TourId)
            .Take(18)
            .Select(t => new ExperienceBrief(
                $"TOUR_{t.TourId}",
                "TOUR",
                t.TourId,
                t.TourName,
                t.DestinationLocationId,
                t.DestinationLocation != null ? t.DestinationLocation.LocationName : "Vietnam",
                "Guided Tour",
                t.StandardPrice,
                t.DurationLabel,
                t.ThumbnailUrl))
            .ToListAsync(ct);

        var stayCandidates = await db.ServiceProviders
            .AsNoTracking()
            .Where(p => p.IsActive)
            .OrderByDescending(p => p.StarRating)
            .Take(18)
            .Select(p => new ExperienceBrief(
                $"PROVIDER_{p.ProviderId}",
                "PROVIDER",
                p.ProviderId,
                p.ProviderName,
                p.LocationId,
                p.Location != null ? p.Location.LocationName : p.Address,
                p.ServiceType,
                p.MinPrice ?? (p.ServiceItems.Where(r => r.IsActive).Select(r => (decimal?)r.BasePrice).Min() ?? 45m),
                p.StarRating != null ? $"{p.StarRating}★ {p.ServiceType}" : p.ServiceType,
                p.ThumbnailUrl))
            .ToListAsync(ct);

        return tourCandidates
            .Concat(stayCandidates)
            .Where(c => !bookedKeys.Contains(c.Key))
            .Take(maxCount)
            .ToList();
    }

    private async Task<List<ExperienceBrief>> LoadBriefsByKeysAsync(
        List<(string Type, int Id)> keys, CancellationToken ct)
    {
        var result = new List<ExperienceBrief>();
        if (keys.Count == 0) return result;

        var tourIds = keys.Where(k => k.Type == "TOUR").Select(k => k.Id).ToList();
        var providerIds = keys.Where(k => k.Type is "HOTEL" or "RESORT" or "RESTAURANT" or "PROVIDER").Select(k => k.Id).ToList();
        var spotIds = keys.Where(k => k.Type == "SPOT").Select(k => k.Id).ToList();

        if (tourIds.Count > 0)
        {
            var tours = await db.TourPackages.AsNoTracking()
                .Where(t => tourIds.Contains(t.TourId))
                .Select(t => new ExperienceBrief(
                    $"TOUR_{t.TourId}",
                    "TOUR",
                    t.TourId,
                    t.TourName,
                    t.DestinationLocationId,
                    t.DestinationLocation != null ? t.DestinationLocation.LocationName : "Vietnam",
                    "Guided Tour",
                    t.StandardPrice,
                    t.DurationLabel,
                    t.ThumbnailUrl))
                .ToListAsync(ct);
            result.AddRange(tours);
        }

        if (providerIds.Count > 0)
        {
            var providers = await db.ServiceProviders.AsNoTracking()
                .Where(p => providerIds.Contains(p.ProviderId))
                .Select(p => new ExperienceBrief(
                    $"PROVIDER_{p.ProviderId}",
                    "PROVIDER",
                    p.ProviderId,
                    p.ProviderName,
                    p.LocationId,
                    p.Location != null ? p.Location.LocationName : p.Address,
                    p.ServiceType,
                    p.MinPrice ?? (p.ServiceItems.Where(r => r.IsActive).Select(r => (decimal?)r.BasePrice).Min() ?? 45m),
                    p.StarRating != null ? $"{p.StarRating}★ {p.ServiceType}" : p.ServiceType,
                    p.ThumbnailUrl))
                .ToListAsync(ct);
            result.AddRange(providers);
        }

        if (spotIds.Count > 0)
        {
            var spots = await db.TouristSpots.AsNoTracking()
                .Where(s => spotIds.Contains(s.SpotId))
                .Select(s => new ExperienceBrief(
                    $"SPOT_{s.SpotId}",
                    "SPOT",
                    s.SpotId,
                    s.SpotName,
                    s.LocationId,
                    s.Location != null ? s.Location.LocationName : (s.AddressDetail ?? "Vietnam"),
                    "Tourist Spot",
                    0m,
                    s.TicketPriceInfo,
                    s.ThumbnailUrl))
                .ToListAsync(ct);
            result.AddRange(spots);
        }

        return result;
    }
}
