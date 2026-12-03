import { request } from './http.js'

function withQuery(path, params = {}) {
  const query = new URLSearchParams()
  for (const [key, value] of Object.entries(params)) {
    if (value !== '' && value != null) query.set(key, value)
  }
  const text = query.toString()
  return text ? `${path}?${text}` : path
}

export const getRoutes = (params) => request(withQuery('/transport/routes', params))
export const getRouteById = (id) => request(`/transport/routes/${id}`)
export const createRoute = (data) =>
  request('/transport/routes', { method: 'POST', body: JSON.stringify(data) })
export const updateRoute = (id, data) =>
  request(`/transport/routes/${id}`, { method: 'PUT', body: JSON.stringify(data) })
export const deleteRoute = (id) =>
  request(`/transport/routes/${id}`, { method: 'DELETE' })

export const getVehicles = () => request('/vehicles')
export const getVehicleById = (id) => request(`/vehicles/${id}`)
export const createVehicle = (data) =>
  request('/vehicles', { method: 'POST', body: JSON.stringify(data) })
export const updateVehicle = (id, data) =>
  request(`/vehicles/${id}`, { method: 'PUT', body: JSON.stringify(data) })
export const deleteVehicle = (id) =>
  request(`/vehicles/${id}`, { method: 'DELETE' })

export const getSchedules = (params = {}) =>
  request(withQuery('/transport/schedules', { pageSize: 500, ...params }))
export const getTransportSchedules = getSchedules
export const getScheduleById = (id) => request(`/transport/schedules/${id}`)
export const createSchedule = (data) =>
  request('/transport/schedules', { method: 'POST', body: JSON.stringify(data) })
export const updateSchedule = (id, data) =>
  request(`/transport/schedules/${id}`, { method: 'PUT', body: JSON.stringify(data) })
export const deleteSchedule = (id) =>
  request(`/transport/schedules/${id}`, { method: 'DELETE' })
