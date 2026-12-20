import { request } from '../api/http.js'

export const USE_DEMO_TOURS = import.meta.env.VITE_USE_DEMO_TOURS === 'true'
const KEY = 'karnel-admin-tours-demo'

const seed = [
  {
    TourId: 1,
    TourCode: 'KAR-DN-001',
    TourName: 'Da Nang – Hoi An – Ba Na Hills – Hue',
    Destination: 'Da Nang',
    DepartureLocation: 'Ha Noi',
    DurationDays: 5,
    DurationNights: 4,
    Price: 299,
    OriginalPrice: 349,
    ImageUrl: 'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=1200',
    Description: 'Explore central Vietnam, beautiful beaches and historic towns.',
    Highlights: 'Hoi An Ancient Town\nBa Na Hills\nHue Imperial City',
    Transport: 'Airplane and tourist bus',
    Meals: 'Breakfast and selected meals',
    IsActive: true,
    CreatedAt: '2026-11-10T09:00:00',
    Departures: [{ DepartureId: 1, Date: '2026-12-05', Seats: 15, Price: 299 }, { DepartureId: 2, Date: '2026-12-18', Seats: 20, Price: 299 }],
    Itinerary: [{ Title: 'Ha Noi – Da Nang – Hue', Description: 'Arrival and sightseeing.' }, { Title: 'Hue – Phong Nha', Description: 'Explore the historical landmarks.' }, { Title: 'Hoi An – Da Nang', Description: 'Discover Hoi An Ancient Town.' }],
    Included: 'Transport, accommodation and guided tours.',
    Excluded: 'Personal expenses.',
    ChildPolicy: 'Contact us for child pricing.',
    PaymentPolicy: 'Payment terms will be confirmed by staff.',
    CancellationPolicy: 'Cancellation conditions depend on departure date.'
  }
]

function addDaysToDate(dateStr, days) {
  if (!dateStr) return ''
  const d = new Date(`${dateStr}T00:00:00Z`)
  if (Number.isNaN(d.getTime())) return dateStr
  d.setUTCDate(d.getUTCDate() + Math.max(0, Number(days) - 1))
  return d.toISOString().slice(0, 10)
}

export function normalizeTour(t) {
  if (!t) return null
  const id = t.tourId ?? t.TourId ?? t.id
  const title = t.tourName ?? t.TourName ?? t.title ?? ''
  const code = t.tourCode ?? t.TourCode ?? ''
  const destinationLocationId = t.destinationLocationId ?? t.DestinationLocationId ?? null
  const departureLocationId = t.departureLocationId ?? t.DepartureLocationId ?? null
  const destination = t.destinationLocationName ?? t.DestinationLocationName ?? t.Destination ?? t.destination ?? ''
  const departure = t.departureLocationName ?? t.DepartureLocationName ?? t.DepartureLocation ?? ''
  const duration = Number(t.durationDays ?? t.DurationDays ?? t.duration ?? 1)
  const durationNights = Number(t.durationNights ?? t.DurationNights ?? Math.max(0, duration - 1))
  const price = Number(t.effectivePrice ?? t.EffectivePrice ?? t.standardPrice ?? t.StandardPrice ?? t.price ?? t.Price ?? 0)
  const originalPrice = Number(t.standardPrice ?? t.StandardPrice ?? t.originalPrice ?? t.OriginalPrice ?? price)
  const image = t.thumbnailUrl ?? t.ThumbnailUrl ?? t.imageUrl ?? t.ImageUrl ?? t.image ?? 'https://images.unsplash.com/photo-1528127269322-539801943592?w=1200'
  const description = t.overviewDescription ?? t.shortIntro ?? t.ShortIntro ?? t.OverviewDescription ?? t.Description ?? t.description ?? ''
  const isActive = t.isActive ?? t.IsActive ?? (t.status === 'active')

  const itineraries = (t.itineraries ?? t.Itineraries ?? t.Itinerary ?? t.itinerary ?? []).map((it, idx) => {
    if (typeof it === 'string') return { DayNumber: idx + 1, Title: it, Description: '' }
    return {
      ItineraryId: it.itineraryId ?? it.ItineraryId,
      DayNumber: it.dayNumber ?? it.DayNumber ?? (idx + 1),
      Title: it.title ?? it.Title ?? '',
      Description: it.description ?? it.Description ?? '',
      MealsIncluded: it.mealsIncluded ?? it.MealsIncluded ?? ''
    }
  })

  const departures = (t.departures ?? t.Departures ?? []).map((d) => {
    const depDate = String(d.departureDate ?? d.DepartureDate ?? d.Date ?? '').slice(0, 10)
    const retDate = String(d.returnDate ?? d.ReturnDate ?? (depDate ? addDaysToDate(depDate, duration) : '')).slice(0, 10)
    const maxSlots = Number(d.maxSlots ?? d.MaxSlots ?? d.Seats ?? 30)
    const booked = Number(d.bookedSlots ?? d.BookedSlots ?? 0)
    const remaining = Number(d.remainingSlots ?? d.RemainingSlots ?? d.availableSeats ?? d.Seats ?? Math.max(0, maxSlots - booked))
    const priceVal = Number(d.priceOverride ?? d.PriceOverride ?? d.ticketPrice ?? d.Price ?? price)
    const depId = d.departureId ?? d.DepartureId
    return {
      DepartureId: depId,
      departureId: depId,
      Date: depDate,
      departureDate: depDate,
      ReturnDate: retDate,
      returnDate: retDate,
      MaxSlots: maxSlots,
      BookedSlots: booked,
      Seats: remaining,
      remainingSlots: remaining,
      Price: priceVal,
      priceOverride: d.priceOverride ?? d.PriceOverride ?? null,
      Status: d.status ?? d.Status ?? (remaining > 0 ? 'Còn chỗ' : 'Hết chỗ')
    }
  })

  const includedServicesList = (t.includedServicesList ?? t.IncludedServicesList ?? []).map((s) => ({
    tourServiceId: s.tourServiceId ?? s.TourServiceId,
    serviceRole: s.serviceRole ?? s.ServiceRole ?? 'ACCOMMODATION',
    providerId: s.providerId ?? s.ProviderId,
    providerName: s.providerName ?? s.ProviderName ?? '',
    vehicleId: s.vehicleId ?? s.VehicleId,
    vehicleName: s.vehicleName ?? s.VehicleName ?? '',
    note: s.note ?? s.Note ?? ''
  }))

  const tourSpots = (t.tourSpots ?? t.TourSpots ?? []).map((sp) => ({
    tourSpotId: sp.tourSpotId ?? sp.TourSpotId,
    spotId: sp.spotId ?? sp.SpotId,
    spotName: sp.spotName ?? sp.SpotName ?? '',
    thumbnailUrl: sp.thumbnailUrl ?? sp.ThumbnailUrl ?? '',
    visitDay: sp.visitDay ?? sp.VisitDay ?? 1,
    note: sp.note ?? sp.Note ?? ''
  }))

  return {
    id,
    TourId: id,
    title,
    TourName: title,
    code,
    TourCode: code,
    destinationLocationId,
    DestinationLocationId: destinationLocationId,
    departureLocationId,
    DepartureLocationId: departureLocationId,
    destination,
    Destination: destination,
    departure,
    DepartureLocation: departure,
    duration,
    DurationDays: duration,
    DurationNights: durationNights,
    DurationLabel: t.durationLabel ?? t.DurationLabel ?? `${duration}D/${durationNights}N`,
    price,
    Price: price,
    originalPrice,
    OriginalPrice: originalPrice,
    isOnSale: Boolean(t.isOnSale ?? t.IsOnSale ?? (price < originalPrice)),
    promotionTitle: t.promotionTitle ?? t.PromotionTitle ?? '',
    image,
    ImageUrl: image,
    description,
    Description: description,
    shortIntro: t.shortIntro ?? t.ShortIntro ?? '',
    overviewDescription: t.overviewDescription ?? t.OverviewDescription ?? description,
    status: isActive ? 'active' : 'inactive',
    IsActive: Boolean(isActive),
    IsFeatured: Boolean(t.isFeatured ?? t.IsFeatured),
    itinerary: itineraries,
    Itinerary: itineraries,
    departures,
    Departures: departures,
    includedServicesList,
    IncludedServicesList: includedServicesList,
    tourSpots,
    TourSpots: tourSpots,
    Highlights: t.highlights ?? t.Highlights ?? '',
    Transport: t.transport ?? t.Transport ?? '',
    Meals: t.meals ?? t.Meals ?? '',
    Included: t.includedServices ?? t.IncludedServices ?? t.included ?? t.Included ?? '',
    Excluded: t.excludedServices ?? t.ExcludedServices ?? t.excluded ?? t.Excluded ?? '',
    ChildPolicy: t.tourPolicy ?? t.TourPolicy ?? t.ChildPolicy ?? '',
    PaymentPolicy: t.paymentPolicy ?? t.PaymentPolicy ?? '',
    CancellationPolicy: t.cancellationPolicy ?? t.CancellationPolicy ?? '',
    CreatedAt: t.createdAt ?? t.CreatedAt ?? ''
  }
}

function readStorage() {
  try {
    const raw = localStorage.getItem(KEY)
    if (raw !== null) {
      const data = JSON.parse(raw)
      if (Array.isArray(data)) return data.map(normalizeTour)
    }
  } catch {}
  return seed.map((x) => normalizeTour(structuredClone(x)))
}

function writeStorage(items) {
  localStorage.setItem(KEY, JSON.stringify(items))
  window.dispatchEvent(new Event('karnel-tours-updated'))
}

export async function listTours(params = {}) {
  if (!USE_DEMO_TOURS) {
    try {
      const query = new URLSearchParams({ pageSize: '500' })
      if (params.keyword) query.set('keyword', params.keyword)
      if (params.destinationLocationId) query.set('destinationLocationId', params.destinationLocationId)
      const res = await request(`/tours?${query.toString()}`)
      const items = Array.isArray(res) ? res : (res?.items || [])
      if (items.length > 0) {
        return items.map(normalizeTour)
      }
    } catch (err) {
      console.warn('Backend tours unavailable, falling back to cached/demo tours:', err.message)
    }
  }
  return readStorage()
}

export async function getTour(id) {
  if (!USE_DEMO_TOURS) {
    try {
      const res = await request(`/tours/${id}`)
      if (res) return normalizeTour(res)
    } catch (err) {
      console.warn(`Backend tour ${id} unavailable, falling back to cached/demo tour:`, err.message)
    }
  }
  return readStorage().find((t) => String(t.TourId) === String(id)) || null
}

/** Locations for the admin tour form dropdowns: [{ LocationId, LocationName }]. */
export async function listTourLocations() {
  const locs = await request('/locations?pageSize=500')
  const list = Array.isArray(locs) ? locs : (locs?.items || [])
  return list
    .map((l) => ({ LocationId: Number(l.locationId ?? l.LocationId), LocationName: l.locationName ?? l.LocationName ?? '' }))
    .filter((l) => Number.isFinite(l.LocationId))
    .sort((a, b) => a.LocationName.localeCompare(b.LocationName))
}

// Accepts an id or an exact location name. Never guesses: an unknown location is an error,
// not silently the first location in the list.
async function resolveLocationId(nameOrId, label) {
  if (Number.isFinite(Number(nameOrId)) && Number(nameOrId) > 0) {
    return Number(nameOrId)
  }
  const target = String(nameOrId || '').trim().toLowerCase()
  if (!target) throw new Error(`Please choose the ${label} location.`)
  const list = await listTourLocations()
  const match = list.find((l) => l.LocationName.trim().toLowerCase() === target)
  if (!match) throw new Error(`Unknown ${label} location "${nameOrId}".`)
  return match.LocationId
}

export async function saveTour(payload, id = null) {
  if (!USE_DEMO_TOURS) {
    try {
      const depLocId = await resolveLocationId(payload.DepartureLocationId || payload.DepartureLocation, 'departure')
      const destLocId = await resolveLocationId(payload.DestinationLocationId || payload.Destination, 'destination')
      const durationDays = Number(payload.DurationDays || 1)
      const durationNights = Number(payload.DurationNights || 0)

      const apiDto = {
        tourCode: payload.TourCode || `KAR-${Date.now().toString().slice(-4)}`,
        tourName: payload.TourName,
        departureLocationId: depLocId,
        destinationLocationId: destLocId,
        durationDays,
        durationNights,
        durationLabel: `${durationDays}D/${durationNights}N`,
        shortIntro: (payload.Description || '').slice(0, 500),
        overviewDescription: payload.Description || '',
        includedServices: payload.Included || '',
        excludedServices: payload.Excluded || '',
        tourPolicy: payload.ChildPolicy || payload.CancellationPolicy || '',
        standardPrice: Number(payload.Price || 0),
        thumbnailUrl: payload.ImageUrl || '',
        isFeatured: Boolean(payload.IsFeatured),
        isActive: Boolean(payload.IsActive),
        itineraries: (payload.Itinerary || []).map((it, idx) => ({
          dayNumber: it.DayNumber || (idx + 1),
          title: it.Title || `Day ${idx + 1}`,
          description: it.Description || '',
          mealsIncluded: it.MealsIncluded || payload.Meals || ''
        }))
      }

      const res = id
        ? await request(`/tours/${id}`, { method: 'PUT', body: JSON.stringify(apiDto) })
        : await request('/tours', { method: 'POST', body: JSON.stringify(apiDto) })

      const savedTourId = res?.tourId ?? res?.TourId ?? id

      // Sync Departures if provided
      const depErrors = []
      if (savedTourId && Array.isArray(payload.Departures) && payload.Departures.length > 0) {
        for (const dep of payload.Departures) {
          const depDate = dep.Date || dep.departureDate
          if (!depDate) continue
          const retDate = dep.ReturnDate || dep.returnDate || addDaysToDate(depDate, durationDays)
          const depPayload = {
            tourId: Number(savedTourId),
            departureDate: depDate,
            returnDate: retDate,
            maxSlots: Number(dep.MaxSlots ?? dep.Seats ?? 20),
            priceOverride: dep.Price ? Number(dep.Price) : null,
            status: 'Available'
          }
          const existingDepId = dep.DepartureId ?? dep.departureId
          if (existingDepId) {
            await request(`/tours/departures/${existingDepId}`, {
              method: 'PUT',
              body: JSON.stringify(depPayload),
            }).catch((e) => depErrors.push(`${depDate}: ${e.message}`))
          } else {
            await request('/tours/departures', {
              method: 'POST',
              body: JSON.stringify(depPayload),
            }).catch((e) => depErrors.push(`${depDate}: ${e.message}`))
          }
        }
      }

      if (depErrors.length > 0) {
        window.dispatchEvent(new Event('karnel-tours-updated'))
        throw new Error(`The tour was saved, but some departures were not (${depErrors.join('; ')}). Open the tour again to fix them.`)
      }

      const refreshed = savedTourId ? await getTour(savedTourId) : normalizeTour(res)
      window.dispatchEvent(new Event('karnel-tours-updated'))
      return refreshed || normalizeTour(res) || payload
    } catch (err) {
      // Do not fall back to localStorage: the admin must see that the server rejected the change.
      throw new Error(err.message || 'Could not save the tour to the server.')
    }
  }

  const items = readStorage()
  if (
    items.some(
      (t) =>
        t.TourCode?.toLowerCase() === payload.TourCode?.toLowerCase() &&
        String(t.TourId) !== String(id)
    )
  ) {
    throw new Error('Tour code already exists.')
  }

  if (id != null) {
    const index = items.findIndex((t) => String(t.TourId) === String(id))
    if (index < 0) throw new Error('Tour not found.')
    items[index] = normalizeTour({ ...items[index], ...payload, TourId: items[index].TourId })
    writeStorage(items)
    return items[index]
  }

  const TourId = Math.max(0, ...items.map((t) => Number(t.TourId) || 0)) + 1
  const item = normalizeTour({ ...payload, TourId, CreatedAt: new Date().toISOString() })
  writeStorage([item, ...items])
  return item
}

export async function deleteTour(id) {
  if (!USE_DEMO_TOURS) {
    try {
      await request(`/tours/${id}`, { method: 'DELETE' })
      window.dispatchEvent(new Event('karnel-tours-updated'))
      return
    } catch (err) {
      throw new Error(err.message || 'Could not delete the tour on the server.')
    }
  }
  writeStorage(readStorage().filter((t) => String(t.TourId) !== String(id)))
}

export async function listPromotionToursFromAdmin() {
  return (await listTours())
    .filter((t) => t.IsActive)
    .map((t) => ({ TourId: t.TourId, TourName: t.TourName }))
}
