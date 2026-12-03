import { getServices } from './servicesApi.js'
import { getSpots } from './spotsApi.js'
import { listTours } from '../data/adminToursStore.js'

export async function basicSearch(q = '') {
  const keyword = (q || '').trim()
  const [spotsRes, toursRes, servicesRes] = await Promise.all([
    getSpots({ keyword, pageSize: 200 }).catch(() => ({ items: [] })),
    listTours({ keyword }).catch(() => []),
    getServices({ keyword, pageSize: 200 }).catch(() => []),
  ])

  const rawSpots = Array.isArray(spotsRes) ? spotsRes : (spotsRes?.items || [])
  const rawTours = Array.isArray(toursRes) ? toursRes : (toursRes?.items || [])
  const rawServices = Array.isArray(servicesRes) ? servicesRes : (servicesRes?.items || [])

  const kwLower = keyword.toLowerCase()

  const spots = rawSpots
    .filter((s) => {
      if (!kwLower) return true
      const text = `${s.spotName || s.SpotName || ''} ${s.locationName || s.LocationName || ''} ${s.shortSummary || s.ShortSummary || ''} ${s.categoryName || ''}`.toLowerCase()
      return text.includes(kwLower)
    })
    .map((s) => ({
      ...s,
      spotId: s.spotId ?? s.SpotId,
      spotName: s.spotName ?? s.SpotName ?? '',
      locationName: s.locationName ?? s.LocationName ?? '',
      categoryName: s.categoryName ?? s.CategoryName ?? '',
      imageUrl: s.thumbnailUrl ?? s.ThumbnailUrl ?? s.imageUrl ?? 'https://images.unsplash.com/photo-1528127269322-539801943592?auto=format&fit=crop&w=800&q=80',
      entryFee: s.ticketPriceInfo ?? s.TicketPriceInfo ?? 'Free entry',
      shortSummary: s.shortSummary ?? s.ShortSummary ?? '',
    }))

  const tours = rawTours
    .filter((t) => {
      if (t.IsActive === false || t.status === 'inactive') return false
      if (!kwLower) return true
      const text = `${t.title || t.TourName || ''} ${t.destination || t.Destination || ''} ${t.departure || ''} ${t.code || ''} ${t.description || ''}`.toLowerCase()
      return text.includes(kwLower)
    })
    .map((t) => ({
      ...t,
      tourId: t.id ?? t.TourId ?? t.tourId,
      tourName: t.title ?? t.TourName ?? t.tourName,
      imageUrl: t.image ?? t.ImageUrl ?? t.thumbnailUrl ?? 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=800&q=80',
      duration: t.DurationLabel ?? `${t.duration || t.DurationDays || 1} days`,
      price: t.price ?? t.Price ?? t.effectivePrice ?? t.standardPrice ?? 0,
      destinationName: t.destination ?? t.Destination ?? '',
    }))

  const services = rawServices

  return { spots, tours, services }
}

export async function advancedSearch(params = {}) {
  const services = await getServices({
    keyword: params.q || params.keyword || '',
    locationId: params.locationId || '',
    serviceType: params.serviceType || params.type || '',
    starRating: params.starRating || '',
    minPrice: params.minPrice,
    maxPrice: params.maxPrice,
    pageSize: 500,
  })

  let list = Array.isArray(services) ? [...services] : []
  if (params.sort === 'price-low') {
    list.sort((a, b) => (Number(a.minPrice) || 0) - (Number(b.minPrice) || 0))
  } else if (params.sort === 'price-high') {
    list.sort((a, b) => (Number(b.minPrice) || 0) - (Number(a.minPrice) || 0))
  } else if (params.sort === 'rating') {
    list.sort((a, b) => (Number(b.starRating) || 0) - (Number(a.starRating) || 0))
  }
  return list
}
