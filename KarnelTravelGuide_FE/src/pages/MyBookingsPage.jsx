import React, { useEffect, useState, useMemo } from 'react'
import { Link, useLocation, useNavigate, useSearchParams } from 'react-router-dom'
import { useAuth } from '../auth/useAuth.js'
import { getMyBookings, getBookingById, cancelBooking } from '../api/bookingApi.js'
import { createPaypalOrder } from '../api/paypalApi.js'
import { getScheduleById } from '../api/transportApi.js'
import { tourService } from '../services/tourService.js'
import '../styles/bookings/MyBookings.css'

const PAGE_SIZE = 8

function classifyBookingStatus(b) {
  const bs = String(b?.bookingStatus || b?.status || '').toLowerCase()
  const ps = String(b?.paymentStatus || '').toLowerCase()
  if (bs.includes('cancel') || bs.includes('hủy') || ps.includes('hết hạn') || ps.includes('expired')) {
    return 'CANCELLED'
  }
  if (
    bs.includes('xác nhận') ||
    bs.includes('confirm') ||
    bs.includes('hoàn tất') ||
    bs.includes('complete') ||
    ps.includes('đã thanh toán') ||
    ps.includes('paid')
  ) {
    return 'CONFIRMED'
  }
  return 'PENDING'
}

function classifyBookingCategory(b) {
  const bt = String(b?.bookingType || '').toUpperCase()
  const firstCat = String(b?.details?.[0]?.serviceCategory || '').toUpperCase()
  if (bt.includes('TOUR') || firstCat.includes('TOUR')) return 'TOUR'
  if (bt.includes('TRANSPORT') || firstCat.includes('TRANSPORT')) return 'TRANSPORT'
  return 'HOTEL'
}

function getCategoryMeta(cat) {
  if (cat === 'TOUR') {
    return { label: 'Guided Tour', icon: '🗺️', cls: 'tour', browseHref: '/tours' }
  }
  if (cat === 'TRANSPORT') {
    return { label: 'Transport', icon: '🚌', cls: 'transport', browseHref: '/transport' }
  }
  return { label: 'Stay & Dining', icon: '🏨', cls: 'hotel', browseHref: '/hotels' }
}

function formatPrice(num) {
  if (num == null) return '$0.00'
  const n = Number(num)
  if (n < 5000) return new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD' }).format(n)
  return Number(num).toLocaleString('en-US') + ' VND'
}

function formatDisplayDate(dStr) {
  if (!dStr) return 'Scheduled'
  const clean = String(dStr).slice(0, 10)
  const d = new Date(`${clean}T00:00:00`)
  if (Number.isNaN(d.getTime())) return clean
  return d.toLocaleDateString('en-GB', { day: '2-digit', month: 'short', year: 'numeric' })
}

function formatDateTime(dStr) {
  if (!dStr) return '—'
  const d = new Date(dStr)
  if (Number.isNaN(d.getTime())) return String(dStr)
  return d.toLocaleString('en-GB', {
    day: '2-digit',
    month: 'short',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit',
  })
}

export default function MyBookingsPage() {
  const { user } = useAuth()
  const navigate = useNavigate()
  const location = useLocation()
  const [searchParams, setSearchParams] = useSearchParams()

  const isHistoryRoute = location.pathname.includes('/booking-history')
  const voucherParam = searchParams.get('voucher') || ''

  const [bookings, setBookings] = useState([])
  const [activeStatusTab, setActiveStatusTab] = useState('ALL')
  const [activeCategoryFilter, setActiveCategoryFilter] = useState('ALL')
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState(null)

  const [lookupCode, setLookupCode] = useState('')
  const [lookupLoading, setLookupLoading] = useState(false)

  const [selectedBooking, setSelectedBooking] = useState(null)
  const [detailLoading, setDetailLoading] = useState(false)
  const [payingCode, setPayingCode] = useState('')
  const [itineraryLoading, setItineraryLoading] = useState(false)
  const [resolvedTours, setResolvedTours] = useState([])
  const [resolvedSchedules, setResolvedSchedules] = useState([])
  const [openDays, setOpenDays] = useState({ 0: true })

  const [showCancelModal, setShowCancelModal] = useState(false)
  const [cancelTargetCode, setCancelTargetCode] = useState('')
  const [cancelReason, setCancelReason] = useState('')
  const [cancelling, setCancelling] = useState(false)

  const [page, setPage] = useState(1)

  useEffect(() => {
    if (user) {
      loadBookings()
    } else {
      setLoading(false)
    }
  }, [user])

  useEffect(() => {
    if (!voucherParam) {
      setSelectedBooking(null)
      return
    }
    let alive = true
    async function fetchVoucher() {
      setDetailLoading(true)
      setError(null)
      try {
        const data = await getBookingById(voucherParam)
        if (alive) {
          setSelectedBooking(data)
          window.scrollTo({ top: 0, behavior: 'smooth' })
        }
      } catch (err) {
        if (alive) {
          setError(err.message || `Booking reference "${voucherParam}" was not found.`)
          setSelectedBooking(null)
        }
      } finally {
        if (alive) setDetailLoading(false)
      }
    }
    fetchVoucher()
    return () => { alive = false }
  }, [voucherParam])

  // Load linked tour day-by-day itineraries & transport schedules for the opened Booking Details
  useEffect(() => {
    const details = selectedBooking?.details || []
    if (!selectedBooking || details.length === 0) {
      setResolvedTours([])
      setResolvedSchedules([])
      return
    }
    let alive = true
    async function loadLinkedSchedules() {
      setItineraryLoading(true)
      setOpenDays({ 0: true })
      try {
        const tourDetails = details.filter(
          (d) =>
            String(d.serviceCategory || '').toUpperCase() === 'TOUR' ||
            (!d.serviceCategory && String(selectedBooking.bookingType || '').toUpperCase() === 'TOUR')
        )
        const transportDetails = details.filter((d) =>
          String(d.serviceCategory || '').toUpperCase().includes('TRANSPORT')
        )

        let cachedTours = null
        const toursOut = []
        const seenTourIds = new Set()

        for (const d of tourDetails) {
          try {
            let targetTourId = d.tourId || d.TourId || null
            if (!targetTourId) {
              if (!cachedTours) {
                cachedTours = await tourService.list().catch(() => [])
              }
              const byDep = d.departureId
                ? cachedTours.find((t) =>
                    (t.departures || []).some((dep) => Number(dep.DepartureId || dep.departureId) === Number(d.departureId))
                  )
                : null
              const needle = String(d.tourName || d.itemName || '').trim().toLowerCase()
              const byName =
                !byDep && needle
                  ? cachedTours.find((t) => String(t.title || t.TourName || '').trim().toLowerCase() === needle) ||
                    cachedTours.find((t) => String(t.title || t.TourName || '').toLowerCase().includes(needle))
                  : null
              targetTourId = (byDep || byName)?.id || (byDep || byName)?.TourId || null
            }
            if (targetTourId && !seenTourIds.has(String(targetTourId))) {
              seenTourIds.add(String(targetTourId))
              const fullTour = await tourService.get(targetTourId)
              if (fullTour) {
                toursOut.push({ tour: fullTour, detail: d })
              }
            }
          } catch {
            // Skip if tour cannot be resolved
          }
        }

        const schedulesOut = []
        const seenSchedIds = new Set()
        for (const d of transportDetails) {
          if (!d.scheduleId || seenSchedIds.has(String(d.scheduleId))) continue
          seenSchedIds.add(String(d.scheduleId))
          try {
            const sched = await getScheduleById(d.scheduleId)
            if (sched) schedulesOut.push({ schedule: sched, detail: d })
          } catch {
            // Skip if schedule cannot be resolved
          }
        }

        if (alive) {
          setResolvedTours(toursOut)
          setResolvedSchedules(schedulesOut)
        }
      } finally {
        if (alive) setItineraryLoading(false)
      }
    }
    loadLinkedSchedules()
    return () => { alive = false }
  }, [selectedBooking])

  useEffect(() => {
    setPage(1)
  }, [activeStatusTab, activeCategoryFilter, isHistoryRoute])

  async function loadBookings() {
    setLoading(true)
    setError(null)
    try {
      const data = await getMyBookings()
      const list = Array.isArray(data) ? data : (data?.items || [])
      setBookings(list)
    } catch (err) {
      setError(err.message || 'Failed to load your travel reservations.')
    } finally {
      setLoading(false)
    }
  }

  async function handleLookupByCode(e) {
    if (e) e.preventDefault()
    const code = String(lookupCode || '').trim().toUpperCase()
    if (!code) return
    setLookupLoading(true)
    setError(null)
    try {
      const data = await getBookingById(code)
      if (data) {
        setSelectedBooking(data)
        setSearchParams({ voucher: code })
      }
    } catch (err) {
      setError(err.message || `Booking reference "${code}" was not found.`)
    } finally {
      setLookupLoading(false)
    }
  }

  function openFullVoucherPage(code) {
    if (!code) return
    setSearchParams({ voucher: code })
  }

  function closeFullVoucherPage() {
    setSearchParams({})
    setSelectedBooking(null)
  }

  function openCancelDialog(booking) {
    if (classifyBookingStatus(booking) !== 'PENDING') return
    setCancelTargetCode(booking.bookingCode)
    setCancelReason('')
    setShowCancelModal(true)
  }

  async function handleConfirmCancel() {
    if (!cancelTargetCode) return
    setCancelling(true)
    try {
      await cancelBooking(cancelTargetCode, cancelReason || 'Cancelled by traveler from My Bookings')
      setShowCancelModal(false)
      if (user) await loadBookings()
      if (selectedBooking && selectedBooking.bookingCode === cancelTargetCode) {
        const refreshed = await getBookingById(cancelTargetCode).catch(() => null)
        setSelectedBooking(refreshed)
      }
    } catch (err) {
      setError(err.message || 'Failed to cancel booking.')
    } finally {
      setCancelling(false)
    }
  }

  async function handlePayNow(bookingCode) {
    if (!bookingCode) return
    setPayingCode(bookingCode)
    setError(null)
    try {
      const order = await createPaypalOrder(bookingCode)
      if (order?.approvalUrl) {
        window.location.href = order.approvalUrl
        return
      }
      navigate(
        `/payment/paypal/success?bookingCode=${encodeURIComponent(bookingCode)}&token=${encodeURIComponent(
          order?.paypalOrderId || ''
        )}`
      )
    } catch (err) {
      setError(err.message || 'Unable to start PayPal payment. The 5-minute hold may have expired.')
    } finally {
      setPayingCode('')
    }
  }

  const stats = useMemo(() => {
    let confirmed = 0
    let pending = 0
    let cancelled = 0
    let totalSpent = 0

    for (const b of bookings) {
      const st = classifyBookingStatus(b)
      if (st === 'CONFIRMED') {
        confirmed += 1
        totalSpent += Number(b.totalAmount || 0)
      } else if (st === 'PENDING') {
        pending += 1
      } else {
        cancelled += 1
      }
    }

    return { total: bookings.length, confirmed, pending, cancelled, totalSpent }
  }, [bookings])

  const filteredBookings = useMemo(() => {
    return bookings.filter((b) => {
      const st = classifyBookingStatus(b)
      const cat = classifyBookingCategory(b)
      if (activeStatusTab !== 'ALL' && st !== activeStatusTab) return false
      if (activeCategoryFilter !== 'ALL' && cat !== activeCategoryFilter) return false
      return true
    })
  }, [bookings, activeStatusTab, activeCategoryFilter])

  const totalPages = Math.max(1, Math.ceil(filteredBookings.length / PAGE_SIZE))
  const paginatedBookings = useMemo(() => {
    const start = (page - 1) * PAGE_SIZE
    return filteredBookings.slice(start, start + PAGE_SIZE)
  }, [filteredBookings, page])

  // ============================================================================
  // VIEW 1: FULL-PAGE E-VOUCHER & BOOKING DETAILS VIEW
  // ============================================================================
  if (voucherParam) {
    if (detailLoading) {
      return (
        <main className="ktb-page">
          <div className="ktb-container ktb-center-state">
            <div className="ktb-spinner" />
            <p>Loading booking details...</p>
          </div>
        </main>
      )
    }

    if (!selectedBooking) {
      return (
        <main className="ktb-page">
          <div className="ktb-container ktb-center-state">
            <h2>Booking details not found</h2>
            <p>{error || 'We could not find a reservation matching this reference code.'}</p>
            <button type="button" className="ktb-btn-primary" onClick={closeFullVoucherPage}>
              ← Back to My Bookings
            </button>
          </div>
        </main>
      )
    }

    const st = classifyBookingStatus(selectedBooking)
    const cat = classifyBookingCategory(selectedBooking)
    const catMeta = getCategoryMeta(cat)

    return (
      <main className="ktb-page">
        <div className="ktb-container">
          {/* Top Navigation Bar */}
          <div className="ktb-detail-topbar no-print">
            <button type="button" className="ktb-back-btn" onClick={closeFullVoucherPage}>
              ← Back to {isHistoryRoute ? 'Booking History' : 'My Bookings'}
            </button>
            <div className="ktb-detail-top-actions">
              <button type="button" className="ktb-btn-outline" onClick={() => window.print()}>
                🖨️ Print Booking Details
              </button>
              {st === 'PENDING' && (
                <>
                  <button
                    type="button"
                    className="ktb-btn-primary"
                    disabled={payingCode === selectedBooking.bookingCode}
                    onClick={() => handlePayNow(selectedBooking.bookingCode)}
                  >
                    {payingCode === selectedBooking.bookingCode ? 'Redirecting...' : 'Pay Now with PayPal →'}
                  </button>
                  <button
                    type="button"
                    className="ktb-btn-danger-ghost"
                    onClick={() => openCancelDialog(selectedBooking)}
                  >
                    Cancel Hold
                  </button>
                </>
              )}
            </div>
          </div>

          {error && (
            <div className="ktb-alert error">
              <span>{error}</span>
              <button type="button" onClick={() => setError(null)}>×</button>
            </div>
          )}

          {/* Official E-Voucher Document Card */}
          <article className="ktb-voucher-sheet">
            {/* Booking Details Hero Banner */}
            <header className="ktb-voucher-hero">
              <div>
                <div className="ktb-voucher-kicker">KARNEL TRAVELS · BOOKING DETAILS</div>
                <h1>{selectedBooking.bookingCode}</h1>
                <p>
                  Issued on {formatDateTime(selectedBooking.createdAt)} · {catMeta.icon} {catMeta.label}
                </p>
              </div>
              <div className="ktb-voucher-status-box">
                <span className={`ktb-status-pill ${st.toLowerCase()}`}>
                  {st === 'CONFIRMED'
                    ? '✓ Confirmed & Paid'
                    : st === 'PENDING'
                    ? 'Pending Payment (5-Min Hold)'
                    : '✕ Cancelled / Expired'}
                </span>
                <div className="ktb-voucher-total-hero">{formatPrice(selectedBooking.totalAmount)}</div>
              </div>
            </header>

            {/* Status Notice Strip */}
            <div className={`ktb-voucher-strip ${st.toLowerCase()}`}>
              {st === 'CONFIRMED' && (
                <span>
                  <strong>Payment finalized:</strong> This reservation is paid and confirmed. Paid bookings are non-cancellable; please present your booking code <strong>{selectedBooking.bookingCode}</strong> at check-in or boarding.
                </span>
              )}
              {st === 'PENDING' && (
                <span>
                  <strong>Action required:</strong> Your seats/rooms are temporarily held for 5 minutes. Complete PayPal checkout before the timer expires, or cancel to release inventory.
                </span>
              )}
              {st === 'CANCELLED' && (
                <span>
                  This reservation is no longer active because it was cancelled or the 5-minute payment hold expired.
                </span>
              )}
            </div>

            {/* Info Grid: Traveler + Trip Schedule + Payment */}
            <div className="ktb-voucher-grid">
              <div className="ktb-info-panel">
                <h3>Lead Traveler</h3>
                <div className="ktb-info-row">
                  <span>Full Name</span>
                  <strong>{selectedBooking.customerName || '—'}</strong>
                </div>
                <div className="ktb-info-row">
                  <span>Email</span>
                  <strong>{selectedBooking.customerEmail || '—'}</strong>
                </div>
                <div className="ktb-info-row">
                  <span>Phone</span>
                  <strong>{selectedBooking.customerPhone || '—'}</strong>
                </div>
              </div>

              <div className="ktb-info-panel">
                <h3>Schedule & Payment</h3>
                <div className="ktb-info-row">
                  <span>Service Start Date</span>
                  <strong>{formatDisplayDate(selectedBooking.serviceStartDate)}</strong>
                </div>
                <div className="ktb-info-row">
                  <span>Payment Method</span>
                  <strong>{selectedBooking.paymentMethod || 'PAYPAL'}</strong>
                </div>
                <div className="ktb-info-row">
                  <span>Payment Status</span>
                  <strong>{selectedBooking.paymentStatus || 'Pending'}</strong>
                </div>
                {selectedBooking.notes && (
                  <div className="ktb-info-row">
                    <span>Notes</span>
                    <strong>{selectedBooking.notes}</strong>
                  </div>
                )}
              </div>
            </div>

            {/* Itemized Services Table */}
            <div className="ktb-voucher-section">
              <h3>Reserved Itinerary & Services</h3>
              <div className="ktb-table-wrap">
                <table className="ktb-table">
                  <thead>
                    <tr>
                      <th>Service / Experience</th>
                      <th>Category</th>
                      <th>Schedule / Dates</th>
                      <th className="num">Qty</th>
                      <th className="num">Unit Rate</th>
                      <th className="num">Line Total</th>
                    </tr>
                  </thead>
                  <tbody>
                    {(selectedBooking.details || []).map((d, idx) => (
                      <tr key={d.detailId || idx}>
                        <td>
                          <strong>{d.tourName || d.routeName || d.itemName || d.serviceCategory}</strong>
                          {d.providerName && (
                            <div className="text-muted small">{d.providerName}</div>
                          )}
                          {d.providerId && (
                            <div className="mt-1 no-print">
                              <Link to={`/services/${d.providerId}`} className="small text-primary text-decoration-none fw-semibold">
                                View Property Details →
                              </Link>
                            </div>
                          )}
                        </td>
                        <td>
                          <span className="ktb-mini-tag">{d.serviceCategory}</span>
                        </td>
                        <td>
                          {d.checkInDate
                            ? `${formatDisplayDate(d.checkInDate)}${d.checkOutDate ? ` → ${formatDisplayDate(d.checkOutDate)}` : ''}`
                            : d.departureDate && d.returnDate
                            ? `${formatDisplayDate(d.departureDate)} → ${formatDisplayDate(d.returnDate)}`
                            : formatDisplayDate(d.departureDate || selectedBooking.serviceStartDate)}
                        </td>
                        <td className="num">× {d.quantity}</td>
                        <td className="num">{formatPrice(d.unitPrice)}</td>
                        <td className="num">
                          <strong>{formatPrice(d.lineTotal ?? d.quantity * d.unitPrice)}</strong>
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            </div>

            {/* Trip Schedule & Day-by-Day Itinerary */}
            {itineraryLoading && (
              <div className="ktb-voucher-section">
                <p className="text-muted small mb-0">Loading trip itinerary & schedule...</p>
              </div>
            )}

            {!itineraryLoading && resolvedTours.map(({ tour, detail }, tIdx) => {
              const itineraries = Array.isArray(tour.itinerary) ? tour.itinerary : []
              const startStr = detail.departureDate || selectedBooking.serviceStartDate
              const baseStart = startStr ? new Date(`${String(startStr).slice(0, 10)}T00:00:00`) : null
              const validStart = baseStart && !Number.isNaN(baseStart.getTime()) ? baseStart : null

              return (
                <div className="ktb-voucher-section" key={`tour-itin-${tour.id || tIdx}`}>
                  <div className="d-flex flex-wrap align-items-center justify-content-between gap-2 mb-3">
                    <div>
                      <h3 className="mb-1">Trip Schedule & Day-by-Day Itinerary</h3>
                      <div className="small text-muted">
                        <strong>{tour.title}</strong>
                        {tour.DurationLabel ? ` · ${tour.DurationLabel}` : tour.duration ? ` · ${tour.duration} days` : ''}
                        {tour.departure || tour.destination ? ` · ${tour.departure || 'Vietnam'} → ${tour.destination}` : ''}
                      </div>
                    </div>
                    <Link to={`/tours/${tour.id}`} className="ktb-btn-outline no-print" style={{ textDecoration: 'none' }}>
                      View Full Tour Details →
                    </Link>
                  </div>

                  {itineraries.length > 0 ? (
                    <div className="d-flex flex-column gap-2">
                      {itineraries.map((day, dIdx) => {
                        const key = `${tIdx}-${dIdx}`
                        const isOpen = dIdx === 0 ? openDays[key] !== false : Boolean(openDays[key])
                        const dayNum = Number(day.DayNumber || dIdx + 1)
                        let dayDateText = ''
                        if (validStart) {
                          const dd = new Date(validStart)
                          dd.setDate(dd.getDate() + (dayNum - 1))
                          dayDateText = dd.toLocaleDateString('en-GB', { day: '2-digit', month: 'short' })
                        }
                        return (
                          <div key={day.ItineraryId || dIdx} className="border rounded-3 bg-white overflow-hidden">
                            <button
                              type="button"
                              className="w-100 d-flex align-items-center justify-content-between text-start px-3 py-2 bg-light border-0"
                              onClick={() => setOpenDays((prev) => ({ ...prev, [key]: !isOpen }))}
                            >
                              <div>
                                <strong className="text-dark">
                                  Day {dayNum}{dayDateText ? ` (${dayDateText})` : ''}: {day.Title}
                                </strong>
                                {day.MealsIncluded && (
                                  <div className="small text-muted">Meals: {day.MealsIncluded}</div>
                                )}
                              </div>
                              <span className="fw-bold text-primary ms-2">{isOpen ? '−' : '+'}</span>
                            </button>
                            {isOpen && (
                              <div className="p-3 small text-secondary" style={{ lineHeight: 1.65 }}>
                                {day.Description || 'Guided sightseeing and curated activities along the itinerary.'}
                              </div>
                            )}
                          </div>
                        )
                      })}
                    </div>
                  ) : (
                    <p className="small text-muted mb-0">
                      Open the tour page to view full itinerary and destination details.
                    </p>
                  )}

                  {tour.Included && (
                    <div className="mt-3 p-3 bg-light rounded-3 border">
                      <div className="small fw-bold text-dark mb-1">Included Services</div>
                      <div className="small text-secondary" style={{ whiteSpace: 'pre-line' }}>
                        {tour.Included}
                      </div>
                    </div>
                  )}
                </div>
              )
            })}

            {!itineraryLoading && resolvedSchedules.map(({ schedule }, sIdx) => (
              <div className="ktb-voucher-section" key={`sched-${schedule.scheduleId || sIdx}`}>
                <h3 className="mb-2">Transport Schedule Details</h3>
                <div className="ktb-voucher-grid">
                  <div className="ktb-info-panel">
                    <div className="ktb-info-row">
                      <span>Route</span>
                      <strong>
                        {schedule.departureLocationName || 'Origin'} → {schedule.destinationLocationName || 'Destination'}
                      </strong>
                    </div>
                    <div className="ktb-info-row">
                      <span>Vehicle</span>
                      <strong>{schedule.vehicleName || 'Karnel Express'} ({schedule.vehicleType || 'Coach'})</strong>
                    </div>
                    <div className="ktb-info-row">
                      <span>Departure</span>
                      <strong>
                        {formatDisplayDate(schedule.departureDate)} · {String(schedule.departureTime || '').slice(0, 5)}
                        {schedule.arrivalTime ? ` → ${String(schedule.arrivalTime).slice(0, 5)}` : ''}
                      </strong>
                    </div>
                  </div>
                  <div className="ktb-info-panel">
                    <div className="ktb-info-row">
                      <span>Pick-up Point</span>
                      <strong>{schedule.pickupPoint || '—'}</strong>
                    </div>
                    <div className="ktb-info-row">
                      <span>Drop-off Point</span>
                      <strong>{schedule.dropoffPoint || '—'}</strong>
                    </div>
                  </div>
                </div>
              </div>
            ))}

            {/* Payment Breakdown */}
            <div className="ktb-voucher-summary">
              <div className="ktb-policy-note">
                <h4>Check-in & Support Information</h4>
                <ul>
                  <li>Arrive at the departure point or hotel reception at least 30 minutes before scheduled time.</li>
                  <li>Bring a valid government-issued ID / Passport matching the Lead Traveler name.</li>
                  <li>An automated email reminder will be sent 1 day prior to your departure date.</li>
                </ul>
              </div>

              <div className="ktb-price-breakdown">
                <div className="ktb-price-line">
                  <span>Subtotal</span>
                  <span>{formatPrice(selectedBooking.subtotalAmount ?? selectedBooking.totalAmount)}</span>
                </div>
                {Number(selectedBooking.discountAmount) > 0 && (
                  <div className="ktb-price-line discount">
                    <span>Promotional Discount</span>
                    <span>−{formatPrice(selectedBooking.discountAmount)}</span>
                  </div>
                )}
                <div className="ktb-price-line grand">
                  <span>Grand Total</span>
                  <strong>{formatPrice(selectedBooking.totalAmount)}</strong>
                </div>
              </div>
            </div>
          </article>
        </div>

        {/* Cancel Modal (accessible from full page too if PENDING) */}
        {showCancelModal && (
          <div className="ktb-modal-backdrop" onClick={() => setShowCancelModal(false)}>
            <div className="ktb-modal" onClick={(e) => e.stopPropagation()}>
              <h3>Cancel Reservation {cancelTargetCode}?</h3>
              <p>Your held seats or rooms will be immediately released back to inventory.</p>
              <label className="ktb-modal-label">
                Reason for cancellation (optional)
                <textarea
                  rows={3}
                  value={cancelReason}
                  onChange={(e) => setCancelReason(e.target.value)}
                  placeholder="e.g. Change of travel dates..."
                />
              </label>
              <div className="ktb-modal-actions">
                <button type="button" className="ktb-btn-outline" onClick={() => setShowCancelModal(false)}>
                  Keep Reservation
                </button>
                <button
                  type="button"
                  className="ktb-btn-danger"
                  disabled={cancelling}
                  onClick={handleConfirmCancel}
                >
                  {cancelling ? 'Cancelling...' : 'Confirm Cancellation'}
                </button>
              </div>
            </div>
          </div>
        )}
      </main>
    )
  }

  // ============================================================================
  // VIEW 2: MAIN BOOKINGS LIST VIEW (KARNEL TRAVELS EDITORIAL THEME)
  // ============================================================================
  return (
    <main className="ktb-page">
      <div className="ktb-container">
        {/* Editorial Hero Header matching Offers / Promotions page */}
        <header className="ktb-hero">
          <div className="ktb-hero-left">
            <div className="ktb-kicker">
              {isHistoryRoute ? 'TRAVEL ARCHIVE & RECEIPTS' : 'MANAGE YOUR JOURNEYS'}
            </div>
            <h1>{isHistoryRoute ? 'Booking history & receipts' : 'Bookings worth looking forward to'}</h1>
            <p>
              {isHistoryRoute
                ? 'Review your past trips, open official E-Vouchers, or re-book your favorite routes.'
                : 'Track your active tours, hotel stays, and inter-provincial transport tickets in one place.'}
            </p>
          </div>

          {/* Quick E-Voucher Lookup */}
          <form className="ktb-lookup-box" onSubmit={handleLookupByCode}>
            <span className="ktb-lookup-icon">⌕</span>
            <input
              type="text"
              placeholder="Lookup booking code (e.g. BK...)"
              value={lookupCode}
              onChange={(e) => setLookupCode(e.target.value.toUpperCase())}
            />
            <button type="submit" disabled={lookupLoading || !lookupCode.trim()}>
              {lookupLoading ? '...' : 'Find'}
            </button>
          </form>
        </header>

        {/* Compact KPI Strip */}
        {user && bookings.length > 0 && (
          <section className="ktb-kpi-grid">
            <div className="ktb-kpi-card">
              <span className="ktb-kpi-label">Total Reservations</span>
              <strong className="ktb-kpi-value">{stats.total}</strong>
            </div>
            <div className="ktb-kpi-card">
              <span className="ktb-kpi-label">Confirmed & Paid</span>
              <strong className="ktb-kpi-value teal">{stats.confirmed}</strong>
            </div>
            <div className="ktb-kpi-card">
              <span className="ktb-kpi-label">Awaiting Payment</span>
              <strong className="ktb-kpi-value amber">{stats.pending}</strong>
            </div>
            <div className="ktb-kpi-card">
              <span className="ktb-kpi-label">Confirmed Spend</span>
              <strong className="ktb-kpi-value navy">{formatPrice(stats.totalSpent)}</strong>
            </div>
          </section>
        )}

        {/* Pill Filter Bar matching Promotions page */}
        <section className="ktb-filter-bar">
          <div className="ktb-pill-group" role="tablist" aria-label="Booking status">
            {[
              { id: 'ALL', label: `All (${stats.total})` },
              { id: 'CONFIRMED', label: `Confirmed (${stats.confirmed})` },
              { id: 'PENDING', label: `Pending (${stats.pending})` },
              { id: 'CANCELLED', label: `Cancelled (${stats.cancelled})` },
            ].map((t) => (
              <button
                key={t.id}
                type="button"
                role="tab"
                aria-selected={activeStatusTab === t.id}
                className={`ktb-pill ${activeStatusTab === t.id ? 'active' : ''}`}
                onClick={() => setActiveStatusTab(t.id)}
              >
                {t.label}
              </button>
            ))}
          </div>

          <div className="ktb-category-select">
            <select
              value={activeCategoryFilter}
              onChange={(e) => setActiveCategoryFilter(e.target.value)}
              aria-label="Filter by category"
            >
              <option value="ALL">All service types</option>
              <option value="TOUR">Guided Tours</option>
              <option value="HOTEL">Stays & Dining</option>
              <option value="TRANSPORT">Transportation</option>
            </select>
          </div>
        </section>

        {error && (
          <div className="ktb-alert error">
            <span>{error}</span>
            <button type="button" onClick={() => setError(null)}>×</button>
          </div>
        )}

        {/* Loading State */}
        {loading && (
          <div className="ktb-center-state">
            <div className="ktb-spinner" />
            <p>Loading your travel reservations...</p>
          </div>
        )}

        {/* Empty State */}
        {!loading && filteredBookings.length === 0 && (
          <div className="ktb-empty-card">
            <div className="ktb-empty-icon">🧳</div>
            <h3>{user ? 'No reservations match this filter' : 'Sign in to view your bookings'}</h3>
            <p>
              {user
                ? 'Explore our guided tours, hotels & resorts, or inter-provincial transport to plan your next trip.'
                : 'Sign in to view trips linked to your account, or enter a Booking Code in the search box above.'}
            </p>
            <div className="ktb-empty-actions">
              {!user && (
                <button
                  type="button"
                  className="ktb-btn-primary"
                  onClick={() => navigate('/login', { state: { from: location.pathname } })}
                >
                  Sign In
                </button>
              )}
              <button type="button" className="ktb-btn-outline" onClick={() => navigate('/tours')}>
                Explore Tours
              </button>
              <button type="button" className="ktb-btn-outline" onClick={() => navigate('/hotels')}>
                Browse Hotels
              </button>
              <button type="button" className="ktb-btn-outline" onClick={() => navigate('/transport')}>
                Book Transport
              </button>
            </div>
          </div>
        )}

        {/* Bookings List */}
        {!loading && paginatedBookings.length > 0 && (
          <section className="ktb-list">
            {paginatedBookings.map((b) => {
              const statusClass = classifyBookingStatus(b)
              const cat = classifyBookingCategory(b)
              const catMeta = getCategoryMeta(cat)
              const totalUnits =
                (b.details || []).reduce((acc, d) => acc + (Number(d.quantity) || 1), 0) || 1
              const firstItem = b.details?.[0]
              const serviceTitle =
                firstItem?.tourName ||
                firstItem?.routeName ||
                firstItem?.itemName ||
                `${catMeta.label} Reservation`

              return (
                <article key={b.bookingId || b.bookingCode} className="ktb-card">
                  <div className="ktb-card-head">
                    <div className="ktb-card-meta">
                      <span className={`ktb-cat-badge ${catMeta.cls}`}>
                        {catMeta.icon} {catMeta.label}
                      </span>
                      <span className="ktb-code">{b.bookingCode || `KTG-${b.bookingId}`}</span>
                      {b.createdAt && (
                        <span className="ktb-booked-date">Booked {formatDisplayDate(b.createdAt)}</span>
                      )}
                    </div>
                    <span className={`ktb-status-pill ${statusClass.toLowerCase()}`}>
                      {statusClass === 'CONFIRMED'
                        ? '✓ Confirmed & Paid'
                        : statusClass === 'PENDING'
                        ? 'Pending Payment'
                        : '✕ Cancelled / Expired'}
                    </span>
                  </div>

                  <div className="ktb-card-body">
                    <div className="ktb-card-info">
                      <h3>{serviceTitle}</h3>
                      <div className="ktb-specs">
                        <span>
                          <strong>{formatDisplayDate(b.serviceStartDate)}</strong>
                          {firstItem?.checkOutDate ? ` → ${formatDisplayDate(firstItem.checkOutDate)}` : ''}
                        </span>
                        <span>{totalUnits} Guest(s) / Unit(s)</span>
                        <span>{b.customerName || user?.fullName || 'Traveler'}</span>
                      </div>
                    </div>

                    <div className="ktb-card-price">
                      <span className="ktb-pay-method">{b.paymentMethod || 'PAYPAL'}</span>
                      <strong>{formatPrice(b.totalAmount)}</strong>
                    </div>
                  </div>

                  <div className="ktb-card-foot">
                    <span className="ktb-foot-note">
                      {statusClass === 'CONFIRMED'
                        ? 'Paid & finalized — non-cancellable. Present your booking code at check-in.'
                        : statusClass === 'PENDING'
                        ? 'Held for 5 minutes — complete PayPal payment to confirm.'
                        : 'Reservation cancelled or payment window expired.'}
                    </span>

                    <div className="ktb-card-actions">
                      <button
                        type="button"
                        className="ktb-btn-outline"
                        onClick={() => openFullVoucherPage(b.bookingCode)}
                      >
                        View Booking Details →
                      </button>

                      {statusClass === 'PENDING' && (
                        <>
                          <button
                            type="button"
                            className="ktb-btn-primary"
                            disabled={payingCode === b.bookingCode}
                            onClick={() => handlePayNow(b.bookingCode)}
                          >
                            {payingCode === b.bookingCode ? 'Opening PayPal...' : 'Pay Now'}
                          </button>
                          <button
                            type="button"
                            className="ktb-btn-danger-ghost"
                            onClick={() => openCancelDialog(b)}
                          >
                            Cancel
                          </button>
                        </>
                      )}

                      {statusClass === 'CANCELLED' && (
                        <button
                          type="button"
                          className="ktb-btn-subtle"
                          onClick={() => navigate(catMeta.browseHref)}
                        >
                          Book Again
                        </button>
                      )}
                    </div>
                  </div>
                </article>
              )
            })}

            {totalPages > 1 && (
              <nav className="ktb-pagination" aria-label="Pagination">
                <button disabled={page === 1} onClick={() => setPage((p) => p - 1)}>
                  ‹ Previous
                </button>
                <span>
                  Page <strong>{page}</strong> of {totalPages}
                </span>
                <button disabled={page === totalPages} onClick={() => setPage((p) => p + 1)}>
                  Next ›
                </button>
              </nav>
            )}
          </section>
        )}
      </div>

      {/* Cancel Modal (Only triggered for PENDING bookings) */}
      {showCancelModal && (
        <div className="ktb-modal-backdrop" onClick={() => setShowCancelModal(false)}>
          <div className="ktb-modal" onClick={(e) => e.stopPropagation()}>
            <h3>Cancel Reservation {cancelTargetCode}?</h3>
            <p>Once cancelled, your held rooms, tour slots, or transport seats will be immediately released.</p>
            <label className="ktb-modal-label">
              Reason for cancellation (optional)
              <textarea
                rows={3}
                value={cancelReason}
                onChange={(e) => setCancelReason(e.target.value)}
                placeholder="e.g. Change of travel dates, booked another option..."
              />
            </label>
            <div className="ktb-modal-actions">
              <button type="button" className="ktb-btn-outline" onClick={() => setShowCancelModal(false)}>
                Keep Reservation
              </button>
              <button
                type="button"
                className="ktb-btn-danger"
                disabled={cancelling}
                onClick={handleConfirmCancel}
              >
                {cancelling ? 'Cancelling...' : 'Confirm Cancellation'}
              </button>
            </div>
          </div>
        </div>
      )}
    </main>
  )
}