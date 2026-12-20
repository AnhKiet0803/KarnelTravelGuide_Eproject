import React, { useEffect, useState, useRef, useMemo } from 'react'
import { useNavigate, useLocation, useSearchParams, Link } from 'react-router-dom'
import { useAuth } from '../auth/useAuth.js'
import { createBooking, getBookingById, cancelBooking } from '../api/bookingApi.js'
import { createPaypalOrder, capturePaypalOrder } from '../api/paypalApi.js'
import { getSchedules } from '../api/transportApi.js'
import { getServices, getServiceById } from '../api/servicesApi.js'
import { tourService } from '../services/tourService.js'
import { checkPromoCode } from '../data/adminPromotionsStore.js'
import {
  todayIso,
  tomorrowIso,
  isDateInPast,
  isScheduleInPast,
  filterUpcomingDepartures,
} from '../utils/dateFilters.js'
import '../styles/bookings/BookingPage.css'

const todayStr = () => todayIso()
const tomorrowStr = () => tomorrowIso()
const addOneDayStr = (dStr) => {
  if (!dStr) return new Date(Date.now() + 172800000).toISOString().split('T')[0]
  const d = new Date(`${dStr}T00:00:00Z`)
  if (Number.isNaN(d.getTime())) return new Date(Date.now() + 172800000).toISOString().split('T')[0]
  d.setUTCDate(d.getUTCDate() + 1)
  return d.toISOString().slice(0, 10)
}

function normalizeBookingTypeParam(rawType, pathname = '') {
  const t = String(rawType || '').trim().toLowerCase()
  const p = String(pathname || '').toLowerCase()
  if (
    t === 'hotel' ||
    t === 'accommodation' ||
    t === 'resort' ||
    t === 'restaurant' ||
    t === 'hotel_room' ||
    p.includes('/hotels/booking')
  ) {
    return 'Hotel'
  }
  if (
    t === 'transport' ||
    t === 'transport_ticket' ||
    t === 'bus' ||
    p.includes('/transport/booking')
  ) {
    return 'Transport'
  }
  return 'Tour'
}

const FALLBACK_IMAGES = {
  Tour: 'https://images.unsplash.com/photo-1528127269322-539801943592?auto=format&fit=crop&w=900&q=85',
  Hotel: 'https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=900&q=85',
  Transport: 'https://images.unsplash.com/photo-1544620347-c4fd4a3d5957?auto=format&fit=crop&w=900&q=85',
}

const BOOKING_MODE_META = {
  Tour: {
    eyebrow: 'GUIDED TOUR CHECKOUT',
    title: 'Reserve your tour',
    subtitle: 'Confirm your departure date and traveler info. Slots are held for 5 minutes.',
    stepTitle: 'Tour & Departure',
    unitLabel: 'Travelers',
    unitNoun: 'Travelers',
    backHref: '/tours',
    backLabel: 'All Tours',
    categoryTag: 'Guided Tour',
    icon: '',
  },
  Hotel: {
    eyebrow: 'STAY & DINING CHECKOUT',
    title: 'Complete your stay',
    subtitle: 'Review your room or table, dates, and guest details with instant confirmation.',
    stepTitle: 'Property & Dates',
    unitLabel: 'Rooms / Tables',
    unitNoun: 'Units',
    backHref: '/hotels',
    backLabel: 'Stays & Dining',
    categoryTag: 'Stay & Dining',
    icon: '',
  },
  Transport: {
    eyebrow: 'EXPRESS TRANSPORT CHECKOUT',
    title: 'Book your seats',
    subtitle: 'Verify your inter-provincial route and passenger details.',
    stepTitle: 'Route & Schedule',
    unitLabel: 'Tickets',
    unitNoun: 'Tickets',
    backHref: '/transport',
    backLabel: 'Transportation',
    categoryTag: 'Road Transport',
    icon: '',
  },
}

function formatMoney(amount) {
  const val = Number(amount) || 0
  if (val < 5000) {
    return new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD' }).format(val)
  }
  return new Intl.NumberFormat('en-US').format(val) + ' VND'
}

export default function BookingPage() {
  const { user } = useAuth()
  const navigate = useNavigate()
  const location = useLocation()
  const [searchParams] = useSearchParams()

  const initialType = normalizeBookingTypeParam(searchParams.get('type'), location.pathname)
  const initialTourId = searchParams.get('tourId') || ''
  const initialTourName = searchParams.get('tourName') || ''
  const initialDepartureId = searchParams.get('departureId') || ''
  const initialDate = searchParams.get('date') || searchParams.get('checkInDate') || tomorrowStr()
  const initialCheckOut = searchParams.get('checkOutDate') || addOneDayStr(initialDate)
  const initialScheduleId = searchParams.get('scheduleId') || ''
  const initialRouteName = searchParams.get('routeName') || searchParams.get('route') || ''
  const initialProviderId = searchParams.get('providerId') || ''
  const initialServiceItemId = searchParams.get('serviceItemId') || ''
  const initialItemName = searchParams.get('itemName') || ''
  const initialPrice = parseFloat(searchParams.get('price') || searchParams.get('unitPrice') || '0')
  const initialPromo = searchParams.get('promoCode') || ''
  const returnBookingCode = searchParams.get('bookingCode') || ''
  const returnPaypalToken = searchParams.get('token') || ''

  const [bookingType, setBookingType] = useState(initialType)

  const isPreselectedTour = Boolean(initialTourId)
  const isPreselectedHotel = Boolean(initialProviderId || initialServiceItemId)
  const isPreselectedTransport = Boolean(initialScheduleId)
  const [isEditingSelection, setIsEditingSelection] = useState(false)

  // Contact Info
  const [customerName, setCustomerName] = useState(user?.fullName || '')
  const [customerPhone, setCustomerPhone] = useState(user?.phone || '')
  const [customerEmail, setCustomerEmail] = useState(user?.email || '')
  const [startDate, setStartDate] = useState(initialDate)
  const [checkOutDate, setCheckOutDate] = useState(initialCheckOut)
  const [quantity, setQuantity] = useState(1)
  const [notes, setNotes] = useState('')
  const [paymentMethod, setPaymentMethod] = useState('PAYPAL')

  // Live Catalogs
  const [allTours, setAllTours] = useState([])
  const [tourId, setTourId] = useState(initialTourId)
  const [tourName, setTourName] = useState(initialTourName)
  const [departureId, setDepartureId] = useState(initialDepartureId)
  const [tourDepartures, setTourDepartures] = useState([])
  const [selectedThumb, setSelectedThumb] = useState('')

  const [allSchedules, setAllSchedules] = useState([])
  const [scheduleId, setScheduleId] = useState(initialScheduleId)
  const [routeName, setRouteName] = useState(initialRouteName)

  const [allProviders, setAllProviders] = useState([])
  const [providerId, setProviderId] = useState(initialProviderId)
  const [providerItems, setProviderItems] = useState([])
  const [serviceItemId, setServiceItemId] = useState(initialServiceItemId)
  const [itemName, setItemName] = useState(initialItemName)

  const [unitPrice, setUnitPrice] = useState(initialPrice || 0)

  // Promotion
  const [promoCode, setPromoCode] = useState(initialPromo)
  const [appliedPromo, setAppliedPromo] = useState(null)
  const [promoLoading, setPromoLoading] = useState(false)
  const [promoError, setPromoError] = useState('')

  // Submission & Order
  const [submitting, setSubmitting] = useState(false)
  const [errorMessage, setErrorMessage] = useState('')
  const [bookingResult, setBookingResult] = useState(null)

  // PayPal
  const [paypalLoading, setPaypalLoading] = useState(false)
  const [paypalOrder, setPaypalOrder] = useState(null)
  const [paymentSuccess, setPaymentSuccess] = useState(false)
  const [paymentError, setPaymentError] = useState('')

  // Hold Timer
  const [secondsRemaining, setSecondsRemaining] = useState(300)
  const timerRef = useRef(null)
  const capturedTokensRef = useRef(new Set())
  const submitLockRef = useRef(false)
  const prefilledUserKeyRef = useRef('')

  useEffect(() => {
    const nextType = normalizeBookingTypeParam(searchParams.get('type'), location.pathname)
    setBookingType(nextType)
    setIsEditingSelection(false)
  }, [location.pathname, searchParams])

  useEffect(() => {
    if (!user) {
      prefilledUserKeyRef.current = ''
      return
    }
    const key = `${user.username || ''}|${user.email || ''}|${user.phone || ''}`
    if (prefilledUserKeyRef.current === key) return
    prefilledUserKeyRef.current = key
    if (user.fullName || user.username) setCustomerName(user.fullName || user.username)
    if (user.email) setCustomerEmail(user.email)
    if (user.phone) setCustomerPhone(user.phone)
  }, [user])

  // PayPal redirect callback
  useEffect(() => {
    const isPaypalSuccessPath = location.pathname.includes('/payment/paypal/success')
    const isPaypalCancelPath = location.pathname.includes('/payment/paypal/cancel')

    if ((isPaypalSuccessPath || isPaypalCancelPath) && returnBookingCode) {
      const guardKey = `${location.pathname}:${returnBookingCode}:${returnPaypalToken || ''}`
      if (capturedTokensRef.current.has(guardKey)) return
      capturedTokensRef.current.add(guardKey)

      setPaypalLoading(true)
      setPaymentError('')

      getBookingById(returnBookingCode)
        .then(async (bData) => {
          if (!bData) return
          setBookingResult(bData)
          if (bData.holdSecondsRemaining != null) {
            setSecondsRemaining(Math.round(bData.holdSecondsRemaining))
          }

          const existingPaid =
            String(bData.paymentStatus || '').toLowerCase().includes('paid') ||
            String(bData.paymentStatus || '').toLowerCase().includes('đã thanh toán')

          if (existingPaid) {
            setPaymentSuccess(true)
            setPaypalLoading(false)
            return
          }

          if (isPaypalSuccessPath && returnPaypalToken) {
            try {
              await capturePaypalOrder(returnPaypalToken, returnBookingCode)
              setPaymentSuccess(true)
              const refreshed = await getBookingById(returnBookingCode).catch(() => null)
              if (refreshed) setBookingResult(refreshed)
            } catch (err) {
              setPaymentError(err.message || 'Could not capture PayPal order automatically. Click Confirm below.')
              setPaypalOrder({ paypalOrderId: returnPaypalToken, bookingCode: returnBookingCode })
            } finally {
              setPaypalLoading(false)
            }
          } else if (isPaypalCancelPath) {
            setPaymentError('PayPal checkout was cancelled. You can re-open PayPal below before the hold expires.')
            await initiatePaypalOrder(returnBookingCode)
          } else {
            setPaypalLoading(false)
          }
        })
        .catch(() => setPaypalLoading(false))
    }
  }, [location.pathname, returnBookingCode, returnPaypalToken])

  // 1. Load Tours
  useEffect(() => {
    if (bookingType !== 'Tour') return
    let alive = true
    tourService.list()
      .then((list) => {
        if (!alive) return
        const activeTours = (Array.isArray(list) ? list : []).filter((t) => t.IsActive !== false)
        setAllTours(activeTours)
        if (!tourId && activeTours.length > 0) {
          setTourId(String(activeTours[0].TourId || activeTours[0].id))
        }
      })
      .catch(() => {})
    return () => { alive = false }
  }, [bookingType])

  useEffect(() => {
    if (bookingType !== 'Tour' || !tourId) return
    let alive = true
    tourService.get(tourId)
      .then((t) => {
        if (!alive || !t) return
        setTourName(t.title || t.TourName || '')
        setSelectedThumb(t.thumbnailUrl || t.ThumbnailUrl || t.image || '')
        const deps = filterUpcomingDepartures(t.departures || t.Departures || []).filter(
          (d) => (d.Seats ?? d.remainingSlots ?? 1) > 0
        )
        setTourDepartures(deps)
        if (deps.length > 0) {
          const matchedDep = deps.find((d) => String(d.DepartureId || d.departureId) === String(departureId)) || deps[0]
          setDepartureId(String(matchedDep.DepartureId || matchedDep.departureId))
          if (matchedDep.Date || matchedDep.departureDate) {
            setStartDate(String(matchedDep.Date || matchedDep.departureDate).slice(0, 10))
          }
          setUnitPrice(Number(matchedDep.Price ?? matchedDep.priceOverride ?? t.price ?? 150))
        } else {
          setDepartureId('')
          setUnitPrice(Number(t.price || 150))
        }
      })
      .catch(() => {})
    return () => { alive = false }
  }, [bookingType, tourId])

  // 2. Load Transport Schedules
  useEffect(() => {
    if (bookingType !== 'Transport') return
    let alive = true
    getSchedules({ pageSize: 1000 })
      .then((data) => {
        if (!alive) return
        const list = (Array.isArray(data) ? data : (data?.items || [])).filter(
          (s) =>
            (s.availableSeats ?? s.AvailableSeats ?? 0) > 0 &&
            (s.status || s.Status) !== 'Hết chỗ' &&
            (s.status || s.Status) !== 'Sold Out' &&
            !isScheduleInPast(s.departureDate || s.DepartureDate, s.departureTime || s.DepartureTime)
        )
        setAllSchedules(list)
        const targetId = scheduleId || (list[0] ? String(list[0].scheduleId || list[0].ScheduleId) : '')
        if (targetId) {
          if (!scheduleId) setScheduleId(targetId)
          const match = list.find((s) => String(s.scheduleId || s.ScheduleId) === String(targetId))
          if (match) {
            setRouteName(`${match.departureLocationName || 'Origin'} → ${match.destinationLocationName || 'Destination'} (${match.vehicleName || 'Coach'} · ${String(match.departureTime || '').slice(0, 5)})`)
            setUnitPrice(Number(match.ticketPrice ?? match.TicketPrice ?? 25))
            setSelectedThumb(match.thumbnailUrl || '')
            if (match.departureDate || match.DepartureDate) {
              setStartDate(String(match.departureDate || match.DepartureDate).slice(0, 10))
            }
          }
        }
      })
      .catch(() => {})
    return () => { alive = false }
  }, [bookingType, scheduleId])

  // 3. Load Hotels / Services
  useEffect(() => {
    if (bookingType !== 'Hotel') return
    let alive = true
    getServices({ pageSize: 500 })
      .then((list) => {
        if (!alive) return
        const providers = Array.isArray(list) ? list : []
        setAllProviders(providers)

        if (serviceItemId && !providerId) {
          const foundProv = providers.find((p) =>
            (p.items || []).some((it) => String(it.itemId) === String(serviceItemId))
          )
          if (foundProv) {
            setProviderId(String(foundProv.providerId))
            return
          }
        }
        if (!providerId && providers.length > 0) {
          const withRooms = providers.find((p) => (p.items || []).length > 0) || providers[0]
          setProviderId(String(withRooms.providerId))
        }
      })
      .catch(() => {})
    return () => { alive = false }
  }, [bookingType])

  useEffect(() => {
    if (bookingType !== 'Hotel' || !providerId) return
    let alive = true
    getServiceById(providerId)
      .then((prov) => {
        if (!alive || !prov) return
        const items = prov.items || []
        setProviderItems(items)
        setSelectedThumb(prov.thumbnailUrl || '')
        if (items.length > 0) {
          const matchedItem = items.find((it) => String(it.itemId) === String(serviceItemId)) || items[0]
          setServiceItemId(String(matchedItem.itemId))
          setItemName(`${prov.providerName} — ${matchedItem.itemName}`)
          setUnitPrice(Number(matchedItem.basePrice ?? matchedItem.price ?? prov.minPrice ?? 100))
        } else {
          setItemName(prov.providerName)
          setUnitPrice(Number(prov.minPrice || 100))
        }
      })
      .catch(() => {})
    return () => { alive = false }
  }, [bookingType, providerId])

  useEffect(() => {
    if (bookingType === 'Hotel' && startDate && (!checkOutDate || checkOutDate <= startDate)) {
      setCheckOutDate(addOneDayStr(startDate))
    }
  }, [bookingType, startDate, checkOutDate])

  // Hold Timer
  useEffect(() => {
    if (bookingResult && secondsRemaining > 0 && !paymentSuccess) {
      timerRef.current = setInterval(() => {
        setSecondsRemaining((prev) => {
          if (prev <= 1) {
            clearInterval(timerRef.current)
            return 0
          }
          return prev - 1
        })
      }, 1000)
    }
    return () => {
      if (timerRef.current) clearInterval(timerRef.current)
    }
  }, [bookingResult, paymentSuccess])

  const subtotal = Math.max(0, unitPrice * quantity)
  const discount = useMemo(() => {
    if (!appliedPromo) return 0
    if (appliedPromo.discountType === 'PERCENT' || appliedPromo.percent) {
      const pct = Number(appliedPromo.discountValue ?? appliedPromo.percent ?? 0)
      return Math.round(subtotal * (pct / 100) * 100) / 100
    }
    return Math.min(subtotal, Number(appliedPromo.discountValue ?? appliedPromo.discountAmount ?? 0))
  }, [appliedPromo, subtotal])

  const grandTotal = Math.max(0, subtotal - discount)

  useEffect(() => {
    if (initialPromo && subtotal > 0 && !appliedPromo) {
      verifyAndApplyPromo(initialPromo)
    }
  }, [initialPromo, subtotal])

  async function verifyAndApplyPromo(codeToVerify) {
    const code = (codeToVerify || promoCode || '').trim().toUpperCase()
    setPromoError('')
    if (!code) {
      setAppliedPromo(null)
      return
    }
    setPromoLoading(true)
    try {
      const targetType = bookingType === 'Tour' ? 'TOUR' : bookingType === 'Transport' ? 'SCHEDULE' : 'PROVIDER'
      const targetEntityId = bookingType === 'Tour' ? tourId : bookingType === 'Transport' ? scheduleId : providerId
      const res = await checkPromoCode({
        promoCode: code,
        targetType,
        targetEntityId,
        orderAmount: subtotal,
      })
      if (res && res.isValid !== false) {
        setAppliedPromo({
          code: res.promoCode || code,
          title: res.title || 'Promotional Offer',
          discountType: res.discountType || 'PERCENT',
          discountValue: res.discountValue,
          discountAmount: res.discountAmount,
        })
      } else {
        setAppliedPromo(null)
        setPromoError(res?.message || 'Invalid or expired promo code.')
      }
    } catch (err) {
      setAppliedPromo(null)
      setPromoError(err.message || 'Promo code is not applicable for this service.')
    } finally {
      setPromoLoading(false)
    }
  }

  async function handleSubmitBooking(e) {
    if (e && e.preventDefault) e.preventDefault()
    if (submitting || submitLockRef.current) return
    setErrorMessage('')

    if (!customerName.trim() || !customerPhone.trim() || !customerEmail.trim()) {
      setErrorMessage('Please fill in your full name, phone number, and confirmation email.')
      return
    }
    if (!startDate) {
      setErrorMessage('Please select a valid departure or check-in date.')
      return
    }
    if (isDateInPast(startDate)) {
      setErrorMessage('This departure date has already passed and cannot be booked.')
      return
    }

    const category = bookingType === 'Tour' ? 'TOUR' : bookingType === 'Transport' ? 'TRANSPORT_TICKET' : 'HOTEL_ROOM'
    const beBookingType = bookingType === 'Hotel' ? 'HOTEL' : bookingType.toUpperCase()

    const detail = {
      serviceCategory: category,
      quantity: parseInt(quantity) || 1,
    }

    if (bookingType === 'Tour') {
      if (!departureId) {
        setErrorMessage('Please select an available tour departure date.')
        return
      }
      detail.departureId = parseInt(departureId)
    } else if (bookingType === 'Transport') {
      if (!scheduleId) {
        setErrorMessage('Please select a transport schedule.')
        return
      }
      detail.scheduleId = parseInt(scheduleId)
    } else {
      if (!serviceItemId) {
        setErrorMessage('Please select a room or table option.')
        return
      }
      if (!checkOutDate || checkOutDate <= startDate) {
        setErrorMessage('Check-out date must be after check-in date.')
        return
      }
      detail.serviceItemId = parseInt(serviceItemId)
      detail.checkInDate = startDate
      detail.checkOutDate = checkOutDate
    }

    const payload = {
      customerName: customerName.trim(),
      customerPhone: customerPhone.trim(),
      customerEmail: customerEmail.trim(),
      bookingType: beBookingType,
      serviceStartDate: startDate,
      paymentMethod: paymentMethod || 'PAYPAL',
      notes: notes.trim() || null,
      promoCode: appliedPromo?.code || null,
      details: [detail],
    }

    submitLockRef.current = true
    setSubmitting(true)
    try {
      const res = await createBooking(payload)
      setBookingResult(res)
      setSecondsRemaining(res?.holdSecondsRemaining != null ? Math.round(res.holdSecondsRemaining) : 300)

      if (paymentMethod === 'PAYPAL') {
        initiatePaypalOrder(res.bookingCode)
      } else {
        setPaymentSuccess(true)
      }
      window.scrollTo({ top: 0, behavior: 'smooth' })
    } catch (err) {
      setErrorMessage(err.message || 'Unable to create reservation. Please verify your selection.')
    } finally {
      submitLockRef.current = false
      setSubmitting(false)
    }
  }

  async function initiatePaypalOrder(bCode) {
    if (!bCode) return
    setPaypalLoading(true)
    setPaymentError('')
    try {
      const pRes = await createPaypalOrder(bCode)
      setPaypalOrder(pRes)
    } catch (err) {
      setPaymentError(err.message || 'Unable to initialize PayPal order.')
    } finally {
      setPaypalLoading(false)
    }
  }

  async function handleCapturePayment() {
    const orderId = paypalOrder?.paypalOrderId || returnPaypalToken
    const bCode = bookingResult?.bookingCode || returnBookingCode
    if (!orderId || !bCode) {
      setPaymentError('PayPal transaction reference not found.')
      return
    }
    setPaypalLoading(true)
    setPaymentError('')
    try {
      await capturePaypalOrder(orderId, bCode)
      setPaymentSuccess(true)
      const updated = await getBookingById(bCode).catch(() => null)
      if (updated) setBookingResult(updated)
    } catch (err) {
      setPaymentError(err.message || 'PayPal capture failed. Please ensure you approved the order.')
    } finally {
      setPaypalLoading(false)
    }
  }

  async function handleCancelCurrentHold() {
    if (!bookingResult?.bookingCode || paymentSuccess) return
    if (!window.confirm('Cancel this hold and release the reserved slots?')) return
    try {
      await cancelBooking(bookingResult.bookingCode, 'Cancelled by customer during checkout')
      setBookingResult(null)
      setPaypalOrder(null)
      setPaymentSuccess(false)
    } catch (err) {
      setPaymentError(err.message || 'Could not cancel booking.')
    }
  }

  const formattedTimer = `${String(Math.floor(secondsRemaining / 60)).padStart(2, '0')}:${String(secondsRemaining % 60).padStart(2, '0')}`
  const modeMeta = BOOKING_MODE_META[bookingType] || BOOKING_MODE_META.Tour
  const selectedServiceTitle =
    bookingType === 'Tour' ? tourName : bookingType === 'Transport' ? routeName : itemName
  const summaryImage = selectedThumb || FALLBACK_IMAGES[bookingType] || FALLBACK_IMAGES.Tour

  const activeProviderObj = useMemo(
    () => allProviders.find((p) => String(p.providerId) === String(providerId)),
    [allProviders, providerId]
  )
  const activeTourObj = useMemo(
    () => allTours.find((t) => String(t.TourId || t.id) === String(tourId)),
    [allTours, tourId]
  )
  const activeScheduleObj = useMemo(
    () => allSchedules.find((s) => String(s.scheduleId || s.ScheduleId) === String(scheduleId)),
    [allSchedules, scheduleId]
  )

  // ============================================================================
  // VIEW 1: CONFIRMATION / PAYPAL PAYMENT / E-VOUCHER
  // ============================================================================
  if (bookingResult) {
    const finalTotal = bookingResult.totalAmount ?? grandTotal
    const firstDetail = bookingResult.details?.[0]
    const displayServiceName =
      firstDetail?.tourName || firstDetail?.routeName || firstDetail?.itemName || selectedServiceTitle || bookingResult.bookingType

    return (
      <main className="kbk-page">
        <div className="kbk-container kbk-narrow">
          <nav className="kbk-breadcrumb">
            <Link to="/">Home</Link> / <Link to={modeMeta.backHref}>{modeMeta.backLabel}</Link> /{' '}
            <span>{paymentSuccess ? 'Confirmed' : 'Payment'}</span>
          </nav>

          <div className={`kbk-status-banner ${paymentSuccess ? 'success' : secondsRemaining > 0 ? 'hold' : 'expired'}`}>
            <div>
              <strong>
                {paymentSuccess
                  ? '✓ Payment Confirmed — Booking Finalized'
                  : secondsRemaining > 0
                  ? `⏱ Slots Locked — Complete Payment in ${formattedTimer}`
                  : '✕ 5-Minute Reservation Hold Expired'}
              </strong>
              <p>
                {paymentSuccess
                  ? `Reservation ${bookingResult.bookingCode} is finalized. Paid bookings are non-cancellable.`
                  : secondsRemaining > 0
                  ? 'Complete PayPal checkout before the timer reaches 00:00 to confirm your booking.'
                  : 'Your temporary hold expired and slots were released back to inventory.'}
              </p>
            </div>
            {!paymentSuccess && secondsRemaining > 0 && (
              <div className="kbk-timer-pill">{formattedTimer}</div>
            )}
          </div>

          <section className="kbk-confirm-card">
            <div className="kbk-confirm-head">
              <div>
                <span className="kbk-kicker">BOOKING REFERENCE</span>
                <h2>{bookingResult.bookingCode}</h2>
              </div>
              <div className="kbk-confirm-price">
                <span>Total Amount</span>
                <strong>{formatMoney(finalTotal)}</strong>
              </div>
            </div>

            <div className="kbk-confirm-details">
              <div className="kbk-confirm-title">
                <span className="kbk-tag">{modeMeta.icon} {modeMeta.categoryTag}</span>
                <h3>{displayServiceName}</h3>
              </div>

              <div className="kbk-confirm-grid">
                <div>
                  <span>Service Date</span>
                  <strong>
                    {bookingResult.serviceStartDate || startDate}
                    {firstDetail?.checkOutDate ? ` → ${firstDetail.checkOutDate}` : ''}
                  </strong>
                </div>
                <div>
                  <span>Quantity</span>
                  <strong>{firstDetail?.quantity || quantity} {modeMeta.unitNoun}</strong>
                </div>
                <div>
                  <span>Traveler</span>
                  <strong>{bookingResult.customerName || customerName}</strong>
                  <small>{bookingResult.customerEmail || customerEmail}</small>
                </div>
              </div>
            </div>

            {!paymentSuccess && secondsRemaining > 0 && (
              <div className="kbk-paypal-box">
                <div className="kbk-paypal-head">
                  <div>
                    <h4>PayPal Express Checkout</h4>
                    <p>Securely approve {formatMoney(finalTotal)} via PayPal and return automatically.</p>
                  </div>
                  <span className="kbk-ssl-badge">🔒 SSL Encrypted</span>
                </div>

                {paymentError && <div className="kbk-inline-error">{paymentError}</div>}

                {paypalOrder?.approvalUrl ? (
                  <a href={paypalOrder.approvalUrl} className="kbk-btn-primary full">
                    Proceed to PayPal ({formatMoney(finalTotal)}) →
                  </a>
                ) : returnPaypalToken ? (
                  <button
                    type="button"
                    className="kbk-btn-primary full"
                    disabled={paypalLoading}
                    onClick={handleCapturePayment}
                  >
                    {paypalLoading ? 'Verifying...' : 'Confirm & Verify PayPal Payment'}
                  </button>
                ) : (
                  <button
                    type="button"
                    className="kbk-btn-primary full"
                    disabled={paypalLoading}
                    onClick={() => initiatePaypalOrder(bookingResult.bookingCode)}
                  >
                    {paypalLoading ? 'Initializing PayPal...' : 'Open PayPal Checkout'}
                  </button>
                )}
              </div>
            )}

            <div className="kbk-confirm-actions">
              <div className="kbk-action-group">
                <button type="button" className="kbk-btn-outline" onClick={() => navigate(modeMeta.backHref)}>
                  ← {modeMeta.backLabel}
                </button>
                {!paymentSuccess && secondsRemaining > 0 && (
                  <button type="button" className="kbk-btn-danger-ghost" onClick={handleCancelCurrentHold}>
                    Cancel Hold
                  </button>
                )}
              </div>

              <div className="kbk-action-group">
                <button
                  type="button"
                  className="kbk-btn-primary"
                  onClick={() => navigate(`/my-bookings?voucher=${encodeURIComponent(bookingResult.bookingCode)}`)}
                >
                  View Booking Details →
                </button>
              </div>
            </div>
          </section>
        </div>
      </main>
    )
  }

  // ============================================================================
  // VIEW 2: CLEAN, SOFT EDITORIAL CHECKOUT PAGE
  // ============================================================================
  return (
    <main className="kbk-page">
      <div className="kbk-container">
        {/* Clean Editorial Header */}
        <header className="kbk-header">
          <div>
            <nav className="kbk-breadcrumb">
              <Link to="/">Home</Link> / <Link to={modeMeta.backHref}>{modeMeta.backLabel}</Link> /{' '}
              <span>Checkout</span>
            </nav>
            <div className="kbk-kicker">{modeMeta.eyebrow}</div>
            <h1>{modeMeta.title}</h1>
            <p>{modeMeta.subtitle}</p>
          </div>

          <button type="button" className="kbk-btn-outline" onClick={() => navigate(modeMeta.backHref)}>
            ← {modeMeta.backLabel}
          </button>
        </header>

        {!user && (
          <div className="kbk-guest-bar">
            <span>Booking as a guest. Sign in to auto-fill your contact info and save bookings to My Bookings.</span>
            <div className="kbk-action-group">
              <button
                type="button"
                className="kbk-btn-primary sm"
                onClick={() => navigate('/login', { state: { from: location.pathname + location.search } })}
              >
                Sign In
              </button>
              <button
                type="button"
                className="kbk-btn-outline sm"
                onClick={() => navigate('/register', { state: { from: location.pathname + location.search } })}
              >
                Register
              </button>
            </div>
          </div>
        )}

        {errorMessage && (
          <div className="kbk-inline-error global">
            <span>{errorMessage}</span>
            <button type="button" onClick={() => setErrorMessage('')}>×</button>
          </div>
        )}

        <form onSubmit={handleSubmitBooking} className="kbk-layout">
          {/* LEFT COLUMN: 3 CLEAN STEP CARDS */}
          <div className="kbk-main-col">
            {/* STEP 1 */}
            <section className="kbk-card">
              <div className="kbk-card-title">
                <span className="kbk-step-num">1</span>
                <h2>{modeMeta.stepTitle}</h2>
                {((bookingType === 'Tour' && isPreselectedTour) ||
                  (bookingType === 'Hotel' && isPreselectedHotel) ||
                  (bookingType === 'Transport' && isPreselectedTransport)) && (
                  <button
                    type="button"
                    className="kbk-text-btn"
                    onClick={() => setIsEditingSelection((v) => !v)}
                  >
                    {isEditingSelection ? 'Done' : 'Change'}
                  </button>
                )}
              </div>

              {/* TOUR */}
              {bookingType === 'Tour' && (
                <div className="kbk-form-stack">
                  {isPreselectedTour && !isEditingSelection ? (
                    <div className="kbk-selected-pill">
                      <div>
                        <span className="kbk-tag">{activeTourObj?.TourCode || 'TOUR'}</span>
                        <strong>{tourName || activeTourObj?.TourName || 'Selected Tour'}</strong>
                      </div>
                      <span className="kbk-pill-price">{formatMoney(unitPrice)}</span>
                    </div>
                  ) : (
                    <label className="kbk-field">
                      <span>Tour Package <em>*</em></span>
                      <select
                        value={String(tourId)}
                        onChange={(e) => {
                          setTourId(e.target.value)
                          setDepartureId('')
                        }}
                        required
                      >
                        {allTours.map((t) => {
                          const id = String(t.TourId || t.id)
                          return (
                            <option key={id} value={id}>
                              {t.TourName || t.title} ({formatMoney(t.Price || t.price)})
                            </option>
                          )
                        })}
                      </select>
                    </label>
                  )}

                  <div className="kbk-row-2">
                    <label className="kbk-field">
                      <span>Departure Date <em>*</em></span>
                      {tourDepartures.length > 0 ? (
                        <select
                          value={String(departureId)}
                          onChange={(e) => {
                            const val = e.target.value
                            setDepartureId(val)
                            const dep = tourDepartures.find((d) => String(d.DepartureId || d.departureId) === val)
                            if (dep) {
                              if (dep.Date || dep.departureDate) setStartDate(String(dep.Date || dep.departureDate).slice(0, 10))
                              setUnitPrice(Number(dep.Price ?? dep.priceOverride ?? unitPrice))
                            }
                          }}
                          required
                        >
                          {tourDepartures.map((d) => {
                            const id = String(d.DepartureId || d.departureId)
                            const depDate = String(d.Date || d.departureDate || '').slice(0, 10)
                            const retDate = String(d.ReturnDate || d.returnDate || '').slice(0, 10)
                            const seats = d.Seats ?? d.remainingSlots ?? 0
                            return (
                              <option key={id} value={id}>
                                {depDate}{retDate ? ` → ${retDate}` : ''} ({seats} slots left)
                              </option>
                            )
                          })}
                        </select>
                      ) : (
                        <div className="kbk-empty-field">No open departure dates for this tour.</div>
                      )}
                    </label>

                    <label className="kbk-field">
                      <span>{modeMeta.unitLabel} <em>*</em></span>
                      <div className="kbk-stepper">
                        <button type="button" onClick={() => setQuantity((q) => Math.max(1, q - 1))}>−</button>
                        <input
                          type="number"
                          min={1}
                          max={30}
                          value={quantity}
                          onChange={(e) => setQuantity(Math.max(1, Number(e.target.value) || 1))}
                        />
                        <button type="button" onClick={() => setQuantity((q) => Math.min(30, q + 1))}>+</button>
                      </div>
                    </label>
                  </div>
                </div>
              )}

              {/* HOTEL */}
              {bookingType === 'Hotel' && (
                <div className="kbk-form-stack">
                  {isPreselectedHotel && !isEditingSelection ? (
                    <div className="kbk-selected-pill">
                      <div>
                        <span className="kbk-tag">{activeProviderObj?.serviceType || 'STAY'}</span>
                        <strong>{itemName || activeProviderObj?.providerName}</strong>
                      </div>
                      <span className="kbk-pill-price">{formatMoney(unitPrice)}</span>
                    </div>
                  ) : (
                    <div className="kbk-row-2">
                      <label className="kbk-field">
                        <span>Property <em>*</em></span>
                        <select
                          value={String(providerId)}
                          onChange={(e) => {
                            setProviderId(e.target.value)
                            setServiceItemId('')
                          }}
                          required
                        >
                          {allProviders.map((p) => (
                            <option key={p.providerId} value={String(p.providerId)}>
                              {p.providerName} ({p.locationName || 'Vietnam'})
                            </option>
                          ))}
                        </select>
                      </label>

                      <label className="kbk-field">
                        <span>Room / Table <em>*</em></span>
                        <select
                          value={String(serviceItemId)}
                          onChange={(e) => {
                            const val = e.target.value
                            setServiceItemId(val)
                            const found = providerItems.find((it) => String(it.itemId) === val)
                            if (found) {
                              setItemName(`${activeProviderObj?.providerName || ''} — ${found.itemName}`)
                              setUnitPrice(Number(found.basePrice ?? found.price ?? 100))
                            }
                          }}
                          required
                        >
                          {providerItems.map((it) => (
                            <option key={it.itemId} value={String(it.itemId)}>
                              {it.itemName} — {formatMoney(it.basePrice ?? it.price)}
                            </option>
                          ))}
                        </select>
                      </label>
                    </div>
                  )}

                  <div className="kbk-row-3">
                    <label className="kbk-field">
                      <span>Check-in <em>*</em></span>
                      <input
                        type="date"
                        min={todayStr()}
                        value={startDate}
                        onChange={(e) => {
                          const nextIn = e.target.value
                          if (!nextIn) return
                          setStartDate(nextIn)
                          if (checkOutDate <= nextIn) setCheckOutDate(addOneDayStr(nextIn))
                        }}
                        required
                      />
                    </label>

                    <label className="kbk-field">
                      <span>Check-out <em>*</em></span>
                      <input
                        type="date"
                        min={addOneDayStr(startDate)}
                        value={checkOutDate}
                        onChange={(e) => setCheckOutDate(e.target.value)}
                        required
                      />
                    </label>

                    <label className="kbk-field">
                      <span>{modeMeta.unitLabel} <em>*</em></span>
                      <div className="kbk-stepper">
                        <button type="button" onClick={() => setQuantity((q) => Math.max(1, q - 1))}>−</button>
                        <input
                          type="number"
                          min={1}
                          max={20}
                          value={quantity}
                          onChange={(e) => setQuantity(Math.max(1, Number(e.target.value) || 1))}
                        />
                        <button type="button" onClick={() => setQuantity((q) => Math.min(20, q + 1))}>+</button>
                      </div>
                    </label>
                  </div>
                </div>
              )}

              {/* TRANSPORT */}
              {bookingType === 'Transport' && (
                <div className="kbk-form-stack">
                  {isPreselectedTransport && !isEditingSelection && activeScheduleObj ? (
                    <div className="kbk-selected-pill">
                      <div>
                        <span className="kbk-tag">{activeScheduleObj.vehicleName || 'COACH'}</span>
                        <strong>
                          {activeScheduleObj.departureLocationName} → {activeScheduleObj.destinationLocationName}
                        </strong>
                      </div>
                      <span className="kbk-pill-price">{formatMoney(unitPrice)}</span>
                    </div>
                  ) : (
                    <label className="kbk-field">
                      <span>Route & Departure Schedule <em>*</em></span>
                      <select
                        value={String(scheduleId)}
                        onChange={(e) => {
                          const val = e.target.value
                          setScheduleId(val)
                          const match = allSchedules.find((s) => String(s.scheduleId || s.ScheduleId) === val)
                          if (match) {
                            setRouteName(`${match.departureLocationName} → ${match.destinationLocationName} (${match.vehicleName} · ${String(match.departureTime || '').slice(0, 5)})`)
                            setUnitPrice(Number(match.ticketPrice ?? match.TicketPrice ?? 25))
                            if (match.departureDate || match.DepartureDate) {
                              setStartDate(String(match.departureDate || match.DepartureDate).slice(0, 10))
                            }
                          }
                        }}
                        required
                      >
                        {allSchedules.map((s) => {
                          const sid = String(s.scheduleId || s.ScheduleId)
                          return (
                            <option key={sid} value={sid}>
                              {s.departureLocationName} → {s.destinationLocationName} · {String(s.departureDate || '').slice(0, 10)} ({String(s.departureTime || '').slice(0, 5)}) — {formatMoney(s.ticketPrice)}
                            </option>
                          )
                        })}
                      </select>
                    </label>
                  )}

                  <div className="kbk-row-2">
                    <label className="kbk-field">
                      <span>Departure Date</span>
                      <input type="text" value={startDate} readOnly />
                    </label>

                    <label className="kbk-field">
                      <span>{modeMeta.unitLabel} <em>*</em></span>
                      <div className="kbk-stepper">
                        <button type="button" onClick={() => setQuantity((q) => Math.max(1, q - 1))}>−</button>
                        <input
                          type="number"
                          min={1}
                          max={30}
                          value={quantity}
                          onChange={(e) => setQuantity(Math.max(1, Number(e.target.value) || 1))}
                        />
                        <button type="button" onClick={() => setQuantity((q) => Math.min(30, q + 1))}>+</button>
                      </div>
                    </label>
                  </div>
                </div>
              )}
            </section>

            {/* STEP 2: CONTACT */}
            <section className="kbk-card">
              <div className="kbk-card-title">
                <span className="kbk-step-num">2</span>
                <h2>Traveler Contact</h2>
              </div>

              <div className="kbk-form-stack">
                <div className="kbk-row-3">
                  <label className="kbk-field">
                    <span>Full Name <em>*</em></span>
                    <input
                      type="text"
                      placeholder="e.g. Ngo Quoc Bao"
                      value={customerName}
                      onChange={(e) => setCustomerName(e.target.value)}
                      required
                    />
                  </label>

                  <label className="kbk-field">
                    <span>Phone Number <em>*</em></span>
                    <input
                      type="tel"
                      placeholder="0913 111 010"
                      value={customerPhone}
                      onChange={(e) => setCustomerPhone(e.target.value)}
                      required
                    />
                  </label>

                  <label className="kbk-field">
                    <span>Email for E-Voucher <em>*</em></span>
                    <input
                      type="email"
                      placeholder="traveler@gmail.com"
                      value={customerEmail}
                      onChange={(e) => setCustomerEmail(e.target.value)}
                      required
                    />
                  </label>
                </div>

                <label className="kbk-field">
                  <span>Special Requests <small>(optional)</small></span>
                  <textarea
                    rows={2}
                    placeholder="Window seat, quiet room, vegetarian meal..."
                    value={notes}
                    onChange={(e) => setNotes(e.target.value)}
                  />
                </label>
              </div>
            </section>

            {/* STEP 3: PAYMENT */}
            <section className="kbk-card">
              <div className="kbk-card-title">
                <span className="kbk-step-num">3</span>
                <h2>Payment Method</h2>
              </div>

              <div className="kbk-pay-options">
                <label className={`kbk-pay-card ${paymentMethod === 'PAYPAL' ? 'selected' : ''}`}>
                  <input
                    type="radio"
                    name="paymentMethod"
                    value="PAYPAL"
                    checked={paymentMethod === 'PAYPAL'}
                    onChange={() => setPaymentMethod('PAYPAL')}
                  />
                  <div>
                    <strong>PayPal Express Checkout</strong>
                    <span>Instant confirmation via PayPal, Visa or Mastercard.</span>
                  </div>
                  <span className="kbk-pay-badge teal">Recommended</span>
                </label>

                <label className={`kbk-pay-card ${paymentMethod === 'CASH' ? 'selected' : ''}`}>
                  <input
                    type="radio"
                    name="paymentMethod"
                    value="CASH"
                    checked={paymentMethod === 'CASH'}
                    onChange={() => setPaymentMethod('CASH')}
                  />
                  <div>
                    <strong>Pay at Counter / Property</strong>
                    <span>Reserve now and pay in cash or card upon arrival.</span>
                  </div>
                  <span className="kbk-pay-badge">Pay Later</span>
                </label>
              </div>
            </section>
          </div>

          {/* RIGHT COLUMN: STICKY VISUAL SUMMARY */}
          <aside className="kbk-summary-col">
            <div className="kbk-summary-card">
              <div className="kbk-summary-media">
                <img src={summaryImage} alt={selectedServiceTitle || modeMeta.categoryTag} />
                <span className="kbk-media-badge">{modeMeta.icon} {modeMeta.categoryTag}</span>
              </div>

              <div className="kbk-summary-body">
                <h3>{selectedServiceTitle || 'Select your experience'}</h3>

                <div className="kbk-summary-rows">
                  <div>
                    <span>Date</span>
                    <strong>
                      {startDate}
                      {bookingType === 'Hotel' && checkOutDate ? ` → ${checkOutDate}` : ''}
                    </strong>
                  </div>
                  <div>
                    <span>Rate</span>
                    <strong>{formatMoney(unitPrice)}</strong>
                  </div>
                  <div>
                    <span>Quantity</span>
                    <strong>x {quantity} {modeMeta.unitNoun}</strong>
                  </div>
                  {appliedPromo && (
                    <div className="discount">
                      <span>Promo ({appliedPromo.code})</span>
                      <strong>-{formatMoney(discount)}</strong>
                    </div>
                  )}
                </div>

                {/* Promo Input */}
                <div className="kbk-promo-box">
                  <input
                    type="text"
                    placeholder="Promo code"
                    value={promoCode}
                    onChange={(e) => setPromoCode(e.target.value.toUpperCase())}
                  />
                  <button
                    type="button"
                    disabled={promoLoading || !promoCode.trim()}
                    onClick={() => verifyAndApplyPromo(promoCode)}
                  >
                    {promoLoading ? '...' : 'Apply'}
                  </button>
                </div>
                {promoError && <p className="kbk-promo-msg err">{promoError}</p>}
                {appliedPromo && (
                  <p className="kbk-promo-msg ok">
                    ✓ Saved {formatMoney(discount)}{' '}
                    <button
                      type="button"
                      onClick={() => {
                        setAppliedPromo(null)
                        setPromoCode('')
                        setPromoError('')
                      }}
                    >
                      Remove
                    </button>
                  </p>
                )}

                <div className="kbk-total-row">
                  <div>
                    <span>Total Payable</span>
                    <small>Taxes & fees included</small>
                  </div>
                  <strong>{formatMoney(grandTotal)}</strong>
                </div>

                <button
                  type="submit"
                  className="kbk-btn-primary full"
                  disabled={submitting || unitPrice <= 0}
                >
                  {submitting
                    ? 'Reserving...'
                    : paymentMethod === 'PAYPAL'
                    ? `Reserve & Pay ${formatMoney(grandTotal)}`
                    : `Confirm Reservation (${formatMoney(grandTotal)})`}
                </button>
              </div>
            </div>
          </aside>
        </form>
      </div>
    </main>
  )
}