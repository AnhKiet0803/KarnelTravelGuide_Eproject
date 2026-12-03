import { request } from './http.js'

function withQuery(path, params = {}) {
  const query = new URLSearchParams()
  for (const [key, value] of Object.entries(params)) {
    if (value !== '' && value != null) query.set(key, value)
  }
  const text = query.toString()
  return text ? `${path}?${text}` : path
}

export const CURATED_SERVICES = [
  {
    providerId: 1,
    providerName: 'Karnel Beach Luxury Hotel',
    serviceType: 'Hotel',
    locationId: 1,
    locationName: 'Da Nang',
    address: '128 Vo Nguyen Giap Street, My Khe Beach, Da Nang',
    phone: '0236 3911 888',
    website: 'https://karnel.local/beach-hotel',
    starRating: 5,
    minPrice: 120,
    maxPrice: 350,
    thumbnailUrl: 'https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=1200&q=80',
    imageUrl: 'https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=1200&q=80',
    gallery: [
      'https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=800&q=80',
      'https://images.unsplash.com/photo-1571896349842-33c89424de2d?auto=format&fit=crop&w=800&q=80',
      'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?auto=format&fit=crop&w=800&q=80'
    ],
    amenities: ['Infinity Ocean Pool', 'Complimentary Buffet Breakfast', 'High-Speed Wi-Fi', 'Luxury Spa & Sauna', 'Airport Shuttle', 'Fitness Center'],
    highlights: ['Direct beach access', 'Top-rated rooftop sky lounge', 'Free cancellation'],
    reviewScore: 9.4,
    reviewCount: 384,
    description: 'Situated right along the golden sands of My Khe Beach, Karnel Beach Luxury Hotel offers refined accommodation with panoramic sea views, an infinity sky pool, and authentic Vietnamese and international dining.',
    items: [
      { itemId: 101, itemName: 'Deluxe Ocean View Room', capacity: 2, basePrice: 120, price: 120, totalQuantity: 15, isActive: true, isAvailable: true, description: '1 King Bed · 38 m²' },
      { itemId: 102, itemName: 'Executive Beachfront Suite', capacity: 3, basePrice: 220, price: 220, totalQuantity: 8, isActive: true, isAvailable: true, description: '1 Super King + 1 Sofa · 56 m²' },
      { itemId: 103, itemName: 'Presidential Penthouse', capacity: 4, basePrice: 350, price: 350, totalQuantity: 2, isActive: true, isAvailable: true, description: '2 King Beds · 92 m²' }
    ]
  }
]

function parseAmenities(raw) {
  if (Array.isArray(raw)) return raw.filter(Boolean)
  if (typeof raw === 'string' && raw.trim()) {
    return raw.split(/[,;\n|•]+/).map((s) => s.trim()).filter(Boolean)
  }
  return ['Free Wi-Fi', 'Complimentary Breakfast', 'Swimming Pool', '24/7 Front Desk']
}

function normalizeServiceItem(item) {
  const basePrice = Number(item.basePrice ?? item.BasePrice ?? item.price ?? item.Price ?? 0)
  const totalQuantity = Number(item.totalQuantity ?? item.TotalQuantity ?? 1)
  const availableRooms = item.availableRooms ?? item.AvailableRooms
  const isActive = item.isActive ?? item.IsActive ?? item.isAvailable ?? true
  const isAvailable = availableRooms !== undefined ? Number(availableRooms) > 0 : Boolean(isActive && totalQuantity > 0)

  return {
    ...item,
    itemId: item.itemId ?? item.ItemId,
    providerId: item.providerId ?? item.ProviderId,
    itemName: item.itemName ?? item.ItemName ?? 'Room / Table',
    description: item.description ?? item.Description ?? '',
    capacity: Number(item.capacity ?? item.Capacity ?? 2),
    basePrice,
    price: basePrice,
    totalQuantity,
    bookedRooms: Number(item.bookedRooms ?? item.BookedRooms ?? 0),
    availableRooms: availableRooms !== undefined ? Number(availableRooms) : totalQuantity,
    imageUrl: item.imageUrl ?? item.ImageUrl ?? '',
    isActive: Boolean(isActive),
    isAvailable
  }
}

export function normalizeProvider(s) {
  if (!s) return null
  const rawItems = s.serviceItems ?? s.ServiceItems ?? s.items ?? []
  const items = Array.isArray(rawItems) ? rawItems.map(normalizeServiceItem) : []
  const img = s.thumbnailUrl ?? s.ThumbnailUrl ?? s.imageUrl ?? s.ImageUrl ?? 'https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=1200&q=80'
  const amenitiesList = parseAmenities(s.amenities ?? s.Amenities)

  return {
    ...s,
    providerId: s.providerId ?? s.ProviderId,
    locationId: s.locationId ?? s.LocationId,
    locationName: s.locationName ?? s.LocationName ?? '',
    serviceType: s.serviceType ?? s.ServiceType ?? 'Hotel',
    providerName: s.providerName ?? s.ProviderName ?? '',
    starRating: Number(s.starRating ?? s.StarRating ?? 5),
    address: s.address ?? s.Address ?? '',
    phone: s.phone ?? s.Phone ?? '',
    website: s.website ?? s.Website ?? '',
    minPrice: s.minPrice ?? s.MinPrice ?? (items.length > 0 ? Math.min(...items.map((i) => i.price)) : 0),
    maxPrice: s.maxPrice ?? s.MaxPrice ?? (items.length > 0 ? Math.max(...items.map((i) => i.price)) : 0),
    shortIntro: s.shortIntro ?? s.ShortIntro ?? '',
    detailedDescription: s.detailedDescription ?? s.DetailedDescription ?? s.description ?? '',
    description: s.detailedDescription ?? s.DetailedDescription ?? s.shortIntro ?? s.ShortIntro ?? s.description ?? '',
    checkInOutPolicy: s.checkInOutPolicy ?? s.CheckInOutPolicy ?? '',
    thumbnailUrl: img,
    imageUrl: img,
    gallery: Array.isArray(s.gallery) && s.gallery.length > 0
      ? s.gallery
      : [
          img,
          ...items.map((i) => i.imageUrl).filter(Boolean),
          'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=800&q=80',
          'https://images.unsplash.com/photo-1571896349842-33c89424de2d?auto=format&fit=crop&w=800&q=80',
          'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?auto=format&fit=crop&w=800&q=80'
        ].slice(0, 4),
    amenities: amenitiesList,
    amenitiesRaw: typeof (s.amenities ?? s.Amenities) === 'string' ? (s.amenities ?? s.Amenities) : amenitiesList.join(', '),
    highlights: s.highlights || ['Prime location', 'Verified quality by Karnel Travels', 'Flexible reservation options'],
    reviewScore: s.reviewScore || (s.starRating ? Math.min(9.9, 8.0 + Number(s.starRating) * 0.35).toFixed(1) : 9.2),
    reviewCount: s.reviewCount || 128,
    isActive: s.isActive ?? s.IsActive ?? true,
    serviceItems: items,
    items
  }
}

export async function getServices(params = {}) {
  const queryParams = {
    page: params.page || 1,
    pageSize: params.pageSize || 500,
  }
  if (params.serviceType || params.type) {
    queryParams.serviceType = params.serviceType || params.type
  }
  if (params.locationId) {
    queryParams.locationId = params.locationId
  }
  if (params.starRating) {
    queryParams.starRating = params.starRating
  }
  if (params.keyword || params.q) {
    queryParams.keyword = params.keyword || params.q
  }
  if (params.sortBy) {
    queryParams.sortBy = params.sortBy
  }
  if (params.sortDirection) {
    queryParams.sortDirection = params.sortDirection
  }

  try {
    const serverData = await request(withQuery('/serviceproviders', queryParams))
    const rawList = Array.isArray(serverData) ? serverData : (serverData?.items || [])
    let list = rawList.map(normalizeProvider)

    if (params.minPrice !== '' && params.minPrice != null) {
      const minP = parseFloat(params.minPrice)
      if (!Number.isNaN(minP)) {
        list = list.filter((i) => (Number(i.minPrice) || 0) >= minP)
      }
    }
    if (params.maxPrice !== '' && params.maxPrice != null) {
      const maxP = parseFloat(params.maxPrice)
      if (!Number.isNaN(maxP)) {
        list = list.filter((i) => (Number(i.minPrice) || 0) <= maxP)
      }
    }
    return list
  } catch (err) {
    console.warn('Could not load service providers from backend:', err.message)
    return CURATED_SERVICES.map(normalizeProvider)
  }
}

export async function getServiceById(id) {
  try {
    const serverData = await request(`/serviceproviders/${id}`)
    if (serverData && (serverData.providerId || serverData.ProviderId)) {
      return normalizeProvider(serverData)
    }
  } catch (err) {
    console.warn(`Could not load service provider ${id} from backend:`, err.message)
  }

  const found = CURATED_SERVICES.find((c) => c.providerId === parseInt(id))
  return found ? normalizeProvider(found) : null
}

export async function getAvailableRooms(providerId, checkIn, checkOut) {
  const data = await request(withQuery(`/serviceproviders/${providerId}/available-rooms`, { checkIn, checkOut }))
  const list = Array.isArray(data) ? data : (data?.items || [])
  return list.map(normalizeServiceItem)
}

export async function getLocations() {
  try {
    const data = await request('/locations')
    const list = Array.isArray(data) ? data : (data?.items || [])
    if (list.length > 0) return list
  } catch (err) {
    console.warn('Could not fetch locations from backend:', err.message)
  }
  return [
    { locationId: 1, locationName: 'Da Nang', region: 'Central' },
    { locationId: 2, locationName: 'Quang Nam (Hoi An)', region: 'Central' },
    { locationId: 3, locationName: 'Thua Thien Hue', region: 'Central' },
    { locationId: 4, locationName: 'Khanh Hoa (Nha Trang)', region: 'Central' }
  ]
}

function toProviderDto(data) {
  return {
    locationId: Number(data.locationId ?? data.LocationId ?? 1),
    serviceType: data.serviceType ?? data.ServiceType ?? 'Hotel',
    providerName: (data.providerName ?? data.ProviderName ?? '').trim(),
    starRating: data.starRating != null && data.starRating !== '' ? Number(data.starRating) : 4,
    address: (data.address ?? data.Address ?? '').trim(),
    phone: data.phone ? String(data.phone).trim() : null,
    website: data.website ? String(data.website).trim() : null,
    minPrice: data.minPrice != null && data.minPrice !== '' ? Number(data.minPrice) : null,
    maxPrice: data.maxPrice != null && data.maxPrice !== '' ? Number(data.maxPrice) : null,
    shortIntro: (data.shortIntro ?? data.description ?? '').slice(0, 500) || null,
    detailedDescription: data.detailedDescription ?? data.description ?? null,
    amenities: Array.isArray(data.amenities) ? data.amenities.join(', ') : (data.amenities ?? null),
    checkInOutPolicy: data.checkInOutPolicy ?? 'Check-in: 14:00 · Check-out: 12:00',
    thumbnailUrl: data.thumbnailUrl ?? data.imageUrl ?? null,
    isActive: data.isActive !== false
  }
}

function toServiceItemDto(providerIdOrData, maybeData) {
  const isTwoArg = maybeData !== undefined
  const data = isTwoArg ? maybeData : providerIdOrData
  const providerId = isTwoArg ? Number(providerIdOrData) : Number(data.providerId ?? data.ProviderId)

  return {
    providerId,
    itemName: (data.itemName ?? data.ItemName ?? '').trim(),
    description: data.description ?? data.Description ?? null,
    capacity: Number(data.capacity ?? data.Capacity ?? 2),
    basePrice: Number(data.basePrice ?? data.BasePrice ?? data.price ?? data.Price ?? 0),
    totalQuantity: Number(data.totalQuantity ?? data.TotalQuantity ?? 1),
    imageUrl: data.imageUrl ?? data.ImageUrl ?? null,
    isActive: data.isActive ?? data.isAvailable ?? true
  }
}

export const createService = (data) =>
  request('/serviceproviders', { method: 'POST', body: JSON.stringify(toProviderDto(data)) })

export const updateService = (id, data) =>
  request(`/serviceproviders/${id}`, { method: 'PUT', body: JSON.stringify(toProviderDto(data)) })

export const deleteService = (id) =>
  request(`/serviceproviders/${id}`, { method: 'DELETE' })

export const createServiceItem = (providerIdOrData, maybeData) =>
  request('/serviceproviders/items', {
    method: 'POST',
    body: JSON.stringify(toServiceItemDto(providerIdOrData, maybeData))
  })

export const updateServiceItem = (providerIdOrItemId, maybeItemIdOrData, maybeData) => {
  const isThreeArg = maybeData !== undefined
  const itemId = isThreeArg ? maybeItemIdOrData : providerIdOrItemId
  const dto = isThreeArg
    ? toServiceItemDto(providerIdOrItemId, maybeData)
    : toServiceItemDto(maybeItemIdOrData)
  return request(`/serviceproviders/items/${itemId}`, {
    method: 'PUT',
    body: JSON.stringify(dto)
  })
}

export const deleteServiceItem = (providerIdOrItemId, maybeItemId) => {
  const itemId = maybeItemId !== undefined ? maybeItemId : providerIdOrItemId
  return request(`/serviceproviders/items/${itemId}`, { method: 'DELETE' })
}
