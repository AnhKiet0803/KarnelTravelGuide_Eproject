import { request } from './http.js'

function withQuery(path, params = {}) {
  const query = new URLSearchParams()
  for (const [key, value] of Object.entries(params)) {
    if (value !== '' && value != null) query.set(key, value)
  }
  const text = query.toString()
  return text ? `${path}?${text}` : path
}

export const createBooking = (data) =>
  request('/bookings', {
    method: 'POST',
    body: JSON.stringify(data),
  })

export const getMyBookings = (params = {}) =>
  request(withQuery('/bookings/my-bookings', { pageSize: 200, sortDirection: 'desc', ...params }))

export const getBookingById = (codeOrId) => request(`/bookings/${encodeURIComponent(codeOrId)}`)

export const cancelBooking = (bookingCode, reason) =>
  request(`/bookings/${encodeURIComponent(bookingCode)}/cancel`, {
    method: 'POST',
    body: JSON.stringify({ reason: reason || 'Cancelled by user' }),
  })

export const adminListBookings = (params = {}) =>
  request(withQuery('/bookings/all', { pageSize: 200, sortDirection: 'desc', ...params }))

export const releaseExpiredBookings = () =>
  request('/bookings/release-expired', { method: 'POST' })

export const adminUpdateBookingStatus = async (codeOrId, updateData) => {
  const status = String(updateData?.bookingStatus || '').toLowerCase()
  if (status === 'cancelled' || status === 'hủy') {
    return cancelBooking(codeOrId, updateData?.reason || 'Cancelled by admin')
  }
  return { isSuccess: true, data: updateData }
}
