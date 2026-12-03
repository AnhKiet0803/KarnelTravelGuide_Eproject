import {
  getSpots as apiGetSpots,
  getLocations as apiGetLocations,
  getCategories as apiGetCategories,
  createSpot as apiCreateSpot,
  updateSpot as apiUpdateSpot,
  deleteSpot as apiDeleteSpot,
  createLocation as apiCreateLocation,
  createCategory as apiCreateCategory,
} from '../api/spotsApi.js'

export const SPOTS_KEY = 'karnel-admin-tourist-spots-demo'
export const LOCATIONS_KEY = 'karnel-admin-locations-demo'
export const CATEGORIES_KEY = 'karnel-admin-categories-demo'

export const DEFAULT_LOCATIONS = [
  { LocationId: 1, LocationName: 'Ha Long Bay', Region: 'Northern Vietnam', Description: '' },
  { LocationId: 2, LocationName: 'Hoi An', Region: 'Central Vietnam', Description: '' },
  { LocationId: 3, LocationName: 'Da Nang', Region: 'Central Vietnam', Description: '' },
]
export const DEFAULT_CATEGORIES = [
  { CategoryId: 1, CategoryName: 'Nature' },
  { CategoryId: 2, CategoryName: 'Culture & Heritage' },
  { CategoryId: 3, CategoryName: 'Beaches & Islands' },
  { CategoryId: 4, CategoryName: 'Historical Sites' },
]
export const DEFAULT_SPOTS = [
  { SpotId: 1, SpotName: 'Ha Long Bay', LocationId: 1, CategoryId: 1, ThumbnailUrl: '/images/destinations/halong/main.jpg', Description: 'Limestone islands and emerald waters.', DetailedContent: 'Explore the islands and caves of Ha Long Bay.', IsFeatured: true, CreatedAt: '2026-11-12T09:00:00' },
  { SpotId: 2, SpotName: 'Hoi An Ancient Town', LocationId: 2, CategoryId: 2, ThumbnailUrl: '/images/destinations/hoian/main.jpg', Description: 'Historic streets and traditional architecture.', DetailedContent: 'Discover the lantern-lit streets of Hoi An.', IsFeatured: true, CreatedAt: '2026-11-10T14:30:00' },
]

export function readCollection(key, fallback) {
  try {
    const raw = localStorage.getItem(key)
    if (raw !== null) {
      const data = JSON.parse(raw)
      if (Array.isArray(data)) return data
    }
  } catch (error) {
    console.warn('Unable to read cached data', error)
  }
  return fallback
}

export function writeCollection(key, value) {
  localStorage.setItem(key, JSON.stringify(value))
  window.dispatchEvent(new Event('karnel-spots-changed'))
}

export function getSpots() { return readCollection(SPOTS_KEY, DEFAULT_SPOTS) }
export function getLocations() { return readCollection(LOCATIONS_KEY, DEFAULT_LOCATIONS) }
export function getCategories() { return readCollection(CATEGORIES_KEY, DEFAULT_CATEGORIES) }

export function normalizeSpot(spot) {
  return {
    SpotId: spot.spotId ?? spot.SpotId,
    SpotName: spot.spotName ?? spot.SpotName ?? '',
    LocationId: spot.locationId ?? spot.LocationId,
    LocationName: spot.locationName ?? spot.LocationName,
    CategoryId: spot.categoryId ?? spot.CategoryId,
    CategoryName: spot.categoryName ?? spot.CategoryName,
    ThumbnailUrl: spot.thumbnailUrl ?? spot.ThumbnailUrl ?? '',
    Description: spot.shortSummary ?? spot.ShortSummary ?? spot.description ?? spot.Description ?? '',
    DetailedContent: spot.detailedArticle ?? spot.DetailedArticle ?? spot.detailedContent ?? spot.DetailedContent ?? '',
    OpeningHours: spot.openingHours ?? spot.OpeningHours ?? '08:00 - 18:00',
    TicketPriceInfo: spot.ticketPriceInfo ?? spot.TicketPriceInfo ?? 'Free entry',
    AddressDetail: spot.addressDetail ?? spot.AddressDetail ?? '',
    IsFeatured: Boolean(spot.isFeatured ?? spot.IsFeatured),
    CreatedAt: spot.createdAt ?? spot.CreatedAt ?? ''
  }
}

export async function fetchRemoteSpots() {
  try {
    const res = await apiGetSpots({ pageSize: 500 })
    const items = Array.isArray(res) ? res : (res?.items || [])
    if (items.length > 0) {
      const normalized = items.map(normalizeSpot)
      writeCollection(SPOTS_KEY, normalized)
      return normalized
    }
  } catch (err) {
    console.warn('Could not fetch spots from backend, using fallback:', err.message)
  }
  return getSpots()
}

export async function fetchRemoteLocations() {
  try {
    const res = await apiGetLocations()
    const list = Array.isArray(res) ? res : (res?.items || [])
    if (list.length > 0) {
      const mapped = list.map((l) => ({
        LocationId: l.locationId ?? l.LocationId,
        LocationName: l.locationName ?? l.LocationName,
        Region: l.region ?? l.Region ?? '',
        Description: l.description ?? l.Description ?? '',
      }))
      writeCollection(LOCATIONS_KEY, mapped)
      return mapped
    }
  } catch (err) {
    console.warn('Could not fetch locations from backend, using fallback:', err.message)
  }
  return getLocations()
}

export async function fetchRemoteCategories() {
  try {
    const res = await apiGetCategories()
    const list = Array.isArray(res) ? res : (res?.items || [])
    if (list.length > 0) {
      const mapped = list.map((c) => ({
        CategoryId: c.categoryId ?? c.CategoryId,
        CategoryName: c.categoryName ?? c.CategoryName,
        Description: c.description ?? c.Description ?? '',
      }))
      writeCollection(CATEGORIES_KEY, mapped)
      return mapped
    }
  } catch (err) {
    console.warn('Could not fetch categories from backend, using fallback:', err.message)
  }
  return getCategories()
}

export async function saveSpotRemote(spotData, id = null) {
  const apiPayload = {
    locationId: Number(spotData.LocationId),
    categoryId: Number(spotData.CategoryId),
    spotName: spotData.SpotName,
    thumbnailUrl: spotData.ThumbnailUrl || '',
    shortSummary: spotData.Description || '',
    detailedArticle: spotData.DetailedContent || '',
    openingHours: spotData.OpeningHours || '08:00 - 18:00',
    ticketPriceInfo: spotData.TicketPriceInfo || 'Free entry',
    addressDetail: spotData.AddressDetail || '',
    isFeatured: Boolean(spotData.IsFeatured),
  }

  try {
    const result = id
      ? await apiUpdateSpot(id, apiPayload)
      : await apiCreateSpot(apiPayload)
    await fetchRemoteSpots()
    return result
  } catch (err) {
    console.warn('Remote spot save failed, saving locally:', err.message)
    const latest = getSpots()
    let updated
    if (id) {
      updated = latest.map((s) => String(s.SpotId) === String(id) ? { ...s, ...spotData } : s)
    } else {
      updated = [{ ...spotData, SpotId: nextId(latest, 'SpotId'), CreatedAt: new Date().toISOString() }, ...latest]
    }
    writeCollection(SPOTS_KEY, updated)
    return spotData
  }
}

export async function deleteSpotRemote(id) {
  try {
    await apiDeleteSpot(id)
    await fetchRemoteSpots()
  } catch (err) {
    console.warn('Remote delete failed, deleting locally:', err.message)
    const updated = getSpots().filter((s) => String(s.SpotId) !== String(id))
    writeCollection(SPOTS_KEY, updated)
  }
}

export async function addLocationRemote(locationData) {
  try {
    const res = await apiCreateLocation({
      locationName: locationData.LocationName,
      region: locationData.Region || '',
      description: locationData.Description || '',
    })
    await fetchRemoteLocations()
    return res
  } catch {
    const current = getLocations()
    const item = { ...locationData, LocationId: nextId(current, 'LocationId') }
    writeCollection(LOCATIONS_KEY, [...current, item])
    return item
  }
}

export async function addCategoryRemote(categoryName) {
  try {
    const res = await apiCreateCategory({ categoryName, description: '' })
    await fetchRemoteCategories()
    return res
  } catch {
    const current = getCategories()
    const item = { CategoryName: categoryName, CategoryId: nextId(current, 'CategoryId') }
    writeCollection(CATEGORIES_KEY, [...current, item])
    return item
  }
}

export function nextId(items, key) {
  return Math.max(0, ...items.map((item) => Number(item[key]) || 0)) + 1
}

export function displayDate(value) {
  if (!value) return 'Not available'
  const date = new Date(value)
  if (Number.isNaN(date.getTime())) return 'Not available'
  return new Intl.DateTimeFormat('en-GB', { dateStyle: 'medium', timeStyle: 'short' }).format(date)
}
