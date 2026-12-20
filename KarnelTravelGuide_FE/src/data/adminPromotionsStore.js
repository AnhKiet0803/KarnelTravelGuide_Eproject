import { request } from '../api/http.js'

export const USE_DEMO_PROMOTIONS = import.meta.env.VITE_USE_DEMO_PROMOTIONS === 'true'
const KEY = 'karnel-admin-promotions-demo'

const seed = [
  { PromotionId: 1, PromoCode: 'KARNEL20', Title: 'Ha Long Bay Discovery – Save 20%', DiscountPercent: 20, DiscountAmount: null, StartDate: '2026-01-01', EndDate: '2027-12-31', IsActive: true, ServiceType: 'tour', TourIds: [1], ScheduleIds: [], CreatedAt: '2026-10-20T09:00:00' },
  { PromotionId: 2, PromoCode: 'HOIAN300', Title: 'Hoi An Heritage Escape', DiscountPercent: null, DiscountAmount: 30, StartDate: '2026-01-01', EndDate: '2027-12-31', IsActive: true, ServiceType: 'tour', TourIds: [2], ScheduleIds: [], CreatedAt: '2026-10-21T09:00:00' },
  { PromotionId: 3, PromoCode: 'BALI15', Title: 'Bali Island Getaway', DiscountPercent: 15, DiscountAmount: null, StartDate: '2026-01-01', EndDate: '2027-12-31', IsActive: true, ServiceType: 'tour', TourIds: [3], ScheduleIds: [], CreatedAt: '2026-10-22T09:00:00' }
]

export const demoTours = [
  { TourId: 1, TourName: 'Ha Long Bay Cruise Experience', StandardPrice: 180, Location: 'Ha Long Bay, Vietnam', Duration: '2 days' },
  { TourId: 2, TourName: 'Hoi An Ancient Town Walk', StandardPrice: 120, Location: 'Hoi An, Vietnam', Duration: '1 day' },
  { TourId: 3, TourName: 'Central Vietnam Heritage', StandardPrice: 320, Location: 'Da Nang, Vietnam', Duration: '3 days' }
]

export const demoSchedules = [
  { ScheduleId: 1, RouteId: 1, RouteName: 'Ha Noi → Ha Long', VehicleName: 'Karnel Express Bus', TicketPrice: 25, DepartureTime: '08:00', Type: 'Bus' },
  { ScheduleId: 2, RouteId: 2, RouteName: 'Da Nang → Hoi An', VehicleName: 'Karnel Shuttle', TicketPrice: 15, DepartureTime: '09:30', Type: 'Bus' },
  { ScheduleId: 3, RouteId: 3, RouteName: 'Ha Noi → Ninh Binh', VehicleName: 'Karnel Minibus', TicketPrice: 20, DepartureTime: '07:00', Type: 'Bus' }
]

const array = (v) => (Array.isArray(v) ? v : [])

export const normalize = (p) => {
  if (!p) return null
  const targets = p.targets ?? p.Targets ?? []
  const tourTargets = targets.filter((t) => (t.targetType ?? t.TargetType)?.toUpperCase() === 'TOUR').map((t) => t.targetEntityId ?? t.TargetEntityId).filter((v) => v != null)
  const scheduleTargets = targets.filter((t) => (t.targetType ?? t.TargetType)?.toUpperCase() === 'SCHEDULE').map((t) => t.targetEntityId ?? t.TargetEntityId).filter((v) => v != null)
  const providerTargets = targets.filter((t) => (t.targetType ?? t.TargetType)?.toUpperCase() === 'PROVIDER').map((t) => t.targetEntityId ?? t.TargetEntityId).filter((v) => v != null)
  const hasAllTarget = targets.some((t) => (t.targetType ?? t.TargetType)?.toUpperCase() === 'ALL' || ((t.targetType ?? t.TargetType)?.toUpperCase() === 'TOUR' && (t.targetEntityId ?? t.TargetEntityId) == null))

  const tours = p.TourIds ?? p.tourIds ?? (p.TourPackages ?? p.tourPackages ?? []).map((t) => t.TourId ?? t.tourId) ?? tourTargets
  const schedules = p.ScheduleIds ?? p.scheduleIds ?? (p.Schedules ?? p.schedules ?? []).map((s) => s.ScheduleId ?? s.scheduleId) ?? scheduleTargets

  const tourIds = [...new Set(array(tours.length ? tours : tourTargets).map(Number).filter(Number.isFinite))]
  const scheduleIds = [...new Set(array(schedules.length ? schedules : scheduleTargets).map(Number).filter(Number.isFinite))]
  const providerIds = array(providerTargets).map(Number).filter(Number.isFinite)

  const discountType = (p.discountType ?? p.DiscountType ?? (p.DiscountAmount ? 'FIXED_AMOUNT' : 'PERCENT')).toUpperCase()
  const discountVal = Number(p.discountValue ?? p.DiscountValue ?? p.DiscountPercent ?? p.DiscountAmount ?? 0)

  const discountPercent = discountType === 'PERCENT' ? discountVal : null
  const discountAmount = discountType === 'FIXED_AMOUNT' ? discountVal : null

  const serviceType = p.ServiceType ?? p.serviceType ?? (scheduleIds.length && !tourIds.length ? 'transport' : 'tour')

  return {
    PromotionId: Number(p.PromotionId ?? p.promotionId),
    PromoCode: p.PromoCode ?? p.promoCode ?? '',
    Title: p.Title ?? p.title ?? '',
    Description: p.Description ?? p.description ?? '',
    DiscountType: discountType,
    DiscountValue: discountVal,
    DiscountPercent: discountPercent,
    DiscountAmount: discountAmount,
    StartDate: String(p.StartDate ?? p.startDate ?? '').slice(0, 10),
    EndDate: String(p.EndDate ?? p.endDate ?? '').slice(0, 10),
    MaxUsageSlots: p.MaxUsageSlots ?? p.maxUsageSlots ?? null,
    UsedSlots: Number(p.UsedSlots ?? p.usedSlots ?? 0),
    RemainingSlots: p.RemainingSlots ?? p.remainingSlots ?? null,
    IsActive: Boolean(p.IsActive ?? p.isActive),
    ServiceType: serviceType,
    TourIds: tourIds,
    ScheduleIds: scheduleIds,
    ProviderIds: providerIds,
    AppliesToAll: hasAllTarget || (tourIds.length === 0 && scheduleIds.length === 0 && providerIds.length === 0),
    Targets: targets,
    CreatedAt: p.CreatedAt ?? p.createdAt ?? ''
  }
}

const read = () => {
  try {
    const raw = localStorage.getItem(KEY)
    const value = raw === null ? seed : JSON.parse(raw)
    return Array.isArray(value) ? value : seed
  } catch {
    return seed
  }
}

const write = (items) => {
  localStorage.setItem(KEY, JSON.stringify(items))
  window.dispatchEvent(new Event('karnel-promotions-changed'))
}

const extract = (data) => (Array.isArray(data) ? data : (data?.items ?? data?.data ?? []))

export async function listPromotions() {
  if (!USE_DEMO_PROMOTIONS) {
    try {
      const data = await request('/promotions')
      const items = extract(data)
      if (items.length > 0) return items.map(normalize)
    } catch (err) {
      console.warn('Backend promotions unavailable, using fallback:', err.message)
    }
  }
  return read().map(normalize)
}

export async function getPromotion(id) {
  if (!USE_DEMO_PROMOTIONS) {
    try {
      const data = await request(`/promotions/${id}`)
      if (data) return normalize(data)
    } catch (err) {
      console.warn(`Backend promotion ${id} unavailable:`, err.message)
    }
  }
  return read().map(normalize).find((p) => p.PromotionId === Number(id)) ?? null
}

export async function checkPromoCode({ promoCode, targetType = 'ALL', targetEntityId = null, orderAmount = 0 }) {
  return request('/promotions/check', {
    method: 'POST',
    body: JSON.stringify({
      promoCode: promoCode.trim(),
      targetType,
      targetEntityId: targetEntityId ? Number(targetEntityId) : null,
      orderAmount: Number(orderAmount) || 0,
    }),
  })
}

export async function savePromotion(payload, id = null) {
  if (!USE_DEMO_PROMOTIONS) {
    try {
      const discountType = (payload.DiscountType || (payload.DiscountPercent ? 'PERCENT' : 'FIXED_AMOUNT')).toUpperCase()
      const discountValue = Number(payload.DiscountValue || payload.DiscountPercent || payload.DiscountAmount || 0)
      const targets = [
        ...(payload.TourIds || []).map((tid) => ({ targetType: 'TOUR', targetEntityId: Number(tid) })),
        ...(payload.ScheduleIds || []).map((sid) => ({ targetType: 'SCHEDULE', targetEntityId: Number(sid) })),
      ]
      if (targets.length === 0) {
        targets.push({ targetType: 'ALL', targetEntityId: null })
      }

      const apiPayload = {
        promoCode: payload.PromoCode || '',
        title: payload.Title,
        description: payload.Description || '',
        discountType,
        discountValue,
        startDate: payload.StartDate ? new Date(`${payload.StartDate}T00:00:00Z`).toISOString() : new Date().toISOString(),
        endDate: payload.EndDate ? new Date(`${payload.EndDate}T23:59:59Z`).toISOString() : new Date(Date.now() + 30 * 86400000).toISOString(),
        maxUsageSlots: payload.MaxUsageSlots ? Number(payload.MaxUsageSlots) : null,
        isActive: Boolean(payload.IsActive),
        targets
      }

      const res = id
        ? await request(`/promotions/${id}`, { method: 'PUT', body: JSON.stringify(apiPayload) })
        : await request('/promotions', { method: 'POST', body: JSON.stringify(apiPayload) })

      window.dispatchEvent(new Event('karnel-promotions-changed'))
      return normalize(res) || payload
    } catch (err) {
      // Do not fall back to localStorage: the admin must see that the server rejected the change.
      throw new Error(err.message || 'Could not save promotion to the server.')
    }
  }

  const items = read().map(normalize)
  const nextId = id ? Number(id) : Math.max(0, ...items.map((p) => p.PromotionId)) + 1
  const existing = items.find((p) => p.PromotionId === nextId)
  const entry = normalize({
    ...payload,
    PromotionId: nextId,
    CreatedAt: existing?.CreatedAt || new Date().toISOString()
  })
  const index = items.findIndex((p) => p.PromotionId === nextId)
  if (index >= 0) items[index] = entry
  else items.unshift(entry)
  write(items)
  return entry
}

export async function deletePromotion(id) {
  if (!USE_DEMO_PROMOTIONS) {
    try {
      await request(`/promotions/${id}`, { method: 'DELETE' })
      window.dispatchEvent(new Event('karnel-promotions-changed'))
      return
    } catch (err) {
      throw new Error(err.message || 'Could not delete promotion on the server.')
    }
  }
  write(read().filter((p) => Number(p.PromotionId ?? p.promotionId) !== Number(id)))
}

export async function listPromotionTours() {
  try {
    const data = await request('/tours?pageSize=500')
    const items = extract(data)
    if (items.length > 0) {
      return items.map((t) => ({
        TourId: Number(t.tourId ?? t.TourId),
        TourName: t.tourName ?? t.TourName,
        StandardPrice: Number(t.standardPrice ?? t.StandardPrice ?? 0),
        EffectivePrice: Number(t.effectivePrice ?? t.EffectivePrice ?? t.standardPrice ?? 0),
        IsOnSale: Boolean(t.isOnSale ?? t.IsOnSale),
        PromotionTitle: t.promotionTitle ?? t.PromotionTitle ?? '',
        ThumbnailUrl: t.thumbnailUrl ?? t.ThumbnailUrl ?? '',
        ShortIntro: t.shortIntro ?? t.ShortIntro ?? '',
        Location: t.destinationLocationName ?? t.DestinationLocationName ?? t.departureLocationName ?? 'Vietnam',
        Duration: t.durationLabel ?? t.DurationLabel ?? `${t.durationDays ?? t.DurationDays ?? 1} days`,
        IsFeatured: Boolean(t.isFeatured ?? t.IsFeatured)
      }))
    }
  } catch {}
  return demoTours
}

export async function listPromotionSchedules() {
  try {
    const data = await request('/transport/schedules?pageSize=500')
    const items = extract(data)
    if (items.length > 0) {
      return items.map((s) => ({
        ScheduleId: Number(s.scheduleId ?? s.ScheduleId),
        RouteId: Number(s.routeId ?? s.RouteId),
        RouteName: `${s.departureLocationName ?? s.DepartureLocationName ?? ''} → ${s.destinationLocationName ?? s.DestinationLocationName ?? ''}`,
        VehicleName: s.vehicleName ?? s.VehicleName ?? 'Vehicle',
        TicketPrice: Number(s.ticketPrice ?? s.TicketPrice ?? 0),
        DepartureTime: String(s.departureTime ?? s.DepartureTime ?? '').slice(0, 5),
        Type: s.vehicleType ?? s.VehicleType ?? 'Bus'
      }))
    }
  } catch {}
  return demoSchedules
}
