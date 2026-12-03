import { request } from './http.js'

function withQuery(path, params = {}) {
  const query = new URLSearchParams()
  for (const [key, value] of Object.entries(params)) {
    if (value !== '' && value != null) query.set(key, value)
  }
  const text = query.toString()
  return text ? `${path}?${text}` : path
}

export const getSpots = (params = {}) =>
  request(withQuery('/touristspots', { pageSize: 500, ...params }))
export const getFeaturedSpots = () => request('/touristspots/featured')
export const getSpotById = (id) => request(`/touristspots/${id}`)
export const createSpot = (data) =>
  request('/touristspots', { method: 'POST', body: JSON.stringify(data) })
export const updateSpot = (id, data) =>
  request(`/touristspots/${id}`, { method: 'PUT', body: JSON.stringify(data) })
export const deleteSpot = (id) =>
  request(`/touristspots/${id}`, { method: 'DELETE' })

export const getLocations = () => request('/locations')
export const getLocationById = (id) => request(`/locations/${id}`)
export const createLocation = (data) =>
  request('/locations', { method: 'POST', body: JSON.stringify(data) })
export const updateLocation = (id, data) =>
  request(`/locations/${id}`, { method: 'PUT', body: JSON.stringify(data) })
export const deleteLocation = (id) =>
  request(`/locations/${id}`, { method: 'DELETE' })

export const getCategories = () => request('/categorytypes')
export const getCategoryById = (id) => request(`/categorytypes/${id}`)
export const createCategory = (data) =>
  request('/categorytypes', { method: 'POST', body: JSON.stringify(data) })
export const updateCategory = (id, data) =>
  request(`/categorytypes/${id}`, { method: 'PUT', body: JSON.stringify(data) })
export const deleteCategory = (id) =>
  request(`/categorytypes/${id}`, { method: 'DELETE' })
