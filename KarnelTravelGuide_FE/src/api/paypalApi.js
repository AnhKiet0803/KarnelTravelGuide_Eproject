import { request } from './http.js'

export function createPaypalOrder(bookingCode) {
  return request('/paypal/create-order', {
    method: 'POST',
    body: JSON.stringify({ bookingCode }),
  })
}

export function capturePaypalOrder(paypalOrderId, bookingCode) {
  return request(`/paypal/capture-order/${paypalOrderId}`, {
    method: 'POST',
    body: JSON.stringify({ bookingCode }),
  })
}
