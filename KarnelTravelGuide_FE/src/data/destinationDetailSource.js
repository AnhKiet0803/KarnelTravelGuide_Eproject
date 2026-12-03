import { getSpotById, getLocationById, getCategoryById } from '../api/spotsApi.js'
import { getSpots, getLocations, getCategories } from './adminTouristSpotsStore.js'

export const USE_DEMO_DESTINATIONS =
  import.meta.env.VITE_USE_DEMO_DESTINATIONS === 'true'

const FALLBACK_GALLERY = [
  'https://images.unsplash.com/photo-1528127269322-539801943592?auto=format&fit=crop&w=1200&q=80',
  'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?auto=format&fit=crop&w=1000&q=80',
  'https://images.unsplash.com/photo-1500534623283-312aade485b7?auto=format&fit=crop&w=1000&q=80',
]

const pick = (obj, ...keys) =>
  keys.map((k) => obj?.[k]).find((v) => v !== undefined && v !== null)

function toViewModel(raw, location, category) {
  const id = Number(pick(raw, 'spotId', 'SpotId'))
  const name = pick(raw, 'spotName', 'SpotName') || 'Untitled destination'
  const thumbnail = pick(raw, 'thumbnailUrl', 'ThumbnailUrl')
  const images = thumbnail
    ? [thumbnail, ...FALLBACK_GALLERY.filter((x) => x !== thumbnail)]
    : FALLBACK_GALLERY

  const detailed = String(
    pick(raw, 'detailedArticle', 'DetailedArticle', 'detailedContent', 'DetailedContent') || ''
  )
  const description = String(
    pick(raw, 'shortSummary', 'ShortSummary', 'description', 'Description') || ''
  )
  const locationName =
    pick(location, 'locationName', 'LocationName') ||
    pick(raw, 'locationName', 'LocationName') ||
    'Vietnam'
  const region = pick(location, 'region', 'Region') || ''
  const categoryName =
    pick(category, 'categoryName', 'CategoryName') ||
    pick(raw, 'categoryName', 'CategoryName') ||
    'Cultural & Scenic Attraction'
  const openingHours = pick(raw, 'openingHours', 'OpeningHours') || '07:30 - 17:30'
  const ticketPriceInfo = pick(raw, 'ticketPriceInfo', 'TicketPriceInfo') || 'Free entry'
  const addressDetail = pick(raw, 'addressDetail', 'AddressDetail') || ''

  return {
    id,
    name,
    location: region ? `${locationName} (${region})` : locationName,
    type: categoryName,
    overview: detailed || description || 'No description available yet.',
    shortSummary: description,
    openingHours,
    ticketPriceInfo,
    addressDetail,
    highlights: [
      `Category: ${categoryName}`,
      `Opening hours: ${openingHours}`,
      `Admission: ${ticketPriceInfo}`,
      'Authentic cultural & scenic experience curated by Karnel Travels',
    ],
    images,
    duration: 'Full day',
    languages: 'EN, VI',
  }
}

function fromDemo(id) {
  const raw = getSpots().find((x) => Number(x.SpotId) === Number(id))
  if (!raw) return null
  const location = getLocations().find(
    (x) => Number(x.LocationId) === Number(raw.LocationId)
  )
  const category = getCategories().find(
    (x) => Number(x.CategoryId) === Number(raw.CategoryId)
  )
  return toViewModel(raw, location, category)
}

async function fromBackend(id) {
  try {
    const raw = await getSpotById(id)
    if (!raw) return null
    const locationId = pick(raw, 'locationId', 'LocationId')
    const categoryId = pick(raw, 'categoryId', 'CategoryId')
    const [location, category] = await Promise.all([
      locationId ? getLocationById(locationId).catch(() => null) : null,
      categoryId ? getCategoryById(categoryId).catch(() => null) : null,
    ])
    return toViewModel(raw, location, category)
  } catch (err) {
    console.warn(`Failed to fetch destination ${id} from backend:`, err.message)
    return fromDemo(id)
  }
}

export async function getDestinationDetail(id) {
  return USE_DEMO_DESTINATIONS ? fromDemo(id) : fromBackend(id)
}
