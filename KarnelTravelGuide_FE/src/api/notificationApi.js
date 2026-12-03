import { request } from './http.js'

export const listNotifications = async ({ page = 1, pageSize = 10, type = '', unreadOnly } = {}) => {
  const query = new URLSearchParams()
  if (unreadOnly != null) query.set('unreadOnly', String(unreadOnly))
  const qs = query.toString()
  const raw = await request(qs ? `/notifications?${qs}` : '/notifications')
  const all = Array.isArray(raw) ? raw : (raw?.items || [])
  const unreadCount = all.filter((n) => !n.isRead).length

  let filtered = all
  if (type) {
    filtered = all.filter((n) => {
      const nt = String(n.notificationType || '').toUpperCase()
      if (type === 'BOOKING') return nt.includes('BOOKING') || nt.includes('PAYMENT') || nt.includes('REMINDER')
      return nt.includes(type.toUpperCase())
    })
  }

  const total = filtered.length
  const start = (page - 1) * pageSize
  return {
    items: filtered.slice(start, start + pageSize),
    total,
    totalItems: total,
    unreadCount,
  }
}

export const getUnreadNotificationCount = () => request('/notifications/unread-count')
export const markNotificationRead = (id) => request(`/notifications/${id}/read`, { method: 'PUT' })
export const markAllNotificationsRead = () => request('/notifications/mark-all-read', { method: 'PUT' })
