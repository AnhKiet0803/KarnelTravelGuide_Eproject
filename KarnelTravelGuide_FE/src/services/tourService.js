import { listTours, getTour, saveTour, deleteTour } from '../data/adminToursStore.js'

export const USE_DEMO_TOURS = import.meta.env.VITE_USE_DEMO_TOURS === 'true'

export const tourService = {
  list: async () => {
    return listTours()
  },
  get: async (id) => {
    return getTour(id)
  },
  save: async (data) => {
    return saveTour(data, data.id || data.TourId || null)
  },
  remove: async (id) => {
    return deleteTour(id)
  },
}

export const money = (v) => {
  const val = Number(v) || 0
  if (val <= 0) return '$0.00'
  if (val < 5000) {
    return new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD' }).format(val)
  }
  return new Intl.NumberFormat('en-US').format(val) + ' VND'
}
