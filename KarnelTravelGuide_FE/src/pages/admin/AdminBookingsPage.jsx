import { useEffect, useMemo, useState } from 'react'
import { Link, useNavigate, useParams } from 'react-router-dom'
import {
  adminListBookings,
  cancelBooking,
  getBookingById,
  releaseExpiredBookings,
} from '../../api/bookingApi.js'
import '../../styles/admin/AdminTours.css'

const PAGE_SIZES = [5, 10, 20]

function formatPrice(num) {
  if (num == null) return '$0.00'
  const n = Number(num)
  if (n < 5000) return new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD' }).format(n)
  return Number(num).toLocaleString('en-US') + ' VND'
}

function formatDateTime(val) {
  if (!val) return '—'
  const d = new Date(val)
  if (Number.isNaN(d.getTime())) return String(val)
  return d.toLocaleString('en-GB', {
    day: '2-digit',
    month: 'short',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit',
  })
}

function isPaidStatus(status) {
  const s = String(status || '').toLowerCase()
  return s === 'paid' || s === 'đã thanh toán' || s === 'success'
}

function isCancelledStatus(status) {
  const s = String(status || '').toLowerCase()
  return s.includes('hủy') || s.includes('cancel') || s.includes('expired')
}

export default function AdminBookingsPage() {
  const { code } = useParams()
  const navigate = useNavigate()

  const isDetailPage = Boolean(code)

  const [bookings, setBookings] = useState([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState('')
  const [notice, setNotice] = useState('')
  const [releasing, setReleasing] = useState(false)

  // Filters & Pagination
  const [searchKeyword, setSearchKeyword] = useState('')
  const [typeFilter, setTypeFilter] = useState('all')
  const [statusFilter, setStatusFilter] = useState('all')
  const [paymentFilter, setPaymentFilter] = useState('all')
  const [sort, setSort] = useState('newest')
  const [pageSize, setPageSize] = useState(10)
  const [page, setPage] = useState(1)

  // Dedicated Booking Detail Page State
  const [detailBooking, setDetailBooking] = useState(null)
  const [loadingDetail, setLoadingDetail] = useState(false)
  const [cancelReason, setCancelReason] = useState('Cancelled by administrator')
  const [cancelling, setCancelling] = useState(false)

  useEffect(() => {
    loadBookings()
  }, [])

  // Load detail when route is /admin/bookings/:code
  useEffect(() => {
    setError('')
    setNotice('')
    if (isDetailPage && code) {
      setLoadingDetail(true)
      getBookingById(code)
        .then((data) => {
          if (!data) throw new Error(`Booking ${code} not found.`)
          setDetailBooking(data)
        })
        .catch((err) => setError(err.message || 'Cannot fetch booking details.'))
        .finally(() => setLoadingDetail(false))
    } else {
      setDetailBooking(null)
    }
  }, [isDetailPage, code])

  async function loadBookings() {
    setLoading(true)
    setError('')
    try {
      const data = await adminListBookings({ pageSize: 500 })
      setBookings(Array.isArray(data) ? data : (data?.items || []))
    } catch (err) {
      setError(err.message || 'Failed to load bookings.')
    } finally {
      setLoading(false)
    }
  }

  async function handleReleaseExpired() {
    if (!window.confirm('Release all expired pending bookings and restore their reserved slots?')) return
    setReleasing(true)
    setError('')
    setNotice('')
    try {
      const count = await releaseExpiredBookings()
      setNotice(`Released ${count ?? 0} expired booking(s) and restored their inventory slots.`)
      await loadBookings()
    } catch (err) {
      setError(err.message || 'Failed to release expired bookings.')
    } finally {
      setReleasing(false)
    }
  }

  async function handleCancelBooking(targetCode, customReason) {
    if (!window.confirm(`Are you sure you want to cancel booking ${targetCode} and revert its slots?`)) return
    setCancelling(true)
    setError('')
    setNotice('')
    try {
      await cancelBooking(targetCode, customReason || cancelReason || 'Cancelled by administrator')
      setNotice(`Booking ${targetCode} has been cancelled and slots were released back to inventory.`)
      await loadBookings()
      if (isDetailPage && code) {
        const refreshed = await getBookingById(code).catch(() => null)
        if (refreshed) setDetailBooking(refreshed)
      }
    } catch (err) {
      setError(err.message || 'Failed to cancel booking.')
    } finally {
      setCancelling(false)
    }
  }

  // Stats calculation (Revenue only sums Paid bookings!)
  const stats = useMemo(() => {
    const total = bookings.length
    const paidList = bookings.filter((b) => isPaidStatus(b.paymentStatus))
    const paidCount = paidList.length
    const pendingCount = bookings.filter(
      (b) => !isPaidStatus(b.paymentStatus) && !isCancelledStatus(b.bookingStatus)
    ).length
    const paidRevenue = paidList.reduce((acc, b) => acc + Number(b.totalAmount || 0), 0)
    return { total, paidCount, pendingCount, paidRevenue }
  }, [bookings])

  const filtered = useMemo(() => {
    const q = searchKeyword.trim().toLowerCase()
    return bookings
      .filter((b) => {
        const matchesQ =
          !q ||
          `${b.bookingCode || ''} ${b.customerName || ''} ${b.customerPhone || ''} ${b.customerEmail || ''}`
            .toLowerCase()
            .includes(q)
        const matchesType =
          typeFilter === 'all' ||
          String(b.bookingType || '').toUpperCase().includes(typeFilter.toUpperCase())
        const matchesStatus =
          statusFilter === 'all' ||
          String(b.bookingStatus || '').toLowerCase() === statusFilter.toLowerCase()
        const matchesPay =
          paymentFilter === 'all' ||
          String(b.paymentStatus || '').toLowerCase() === paymentFilter.toLowerCase()
        return matchesQ && matchesType && matchesStatus && matchesPay
      })
      .sort((a, b) => {
        if (sort === 'amountHigh') return Number(b.totalAmount || 0) - Number(a.totalAmount || 0)
        if (sort === 'amountLow') return Number(a.totalAmount || 0) - Number(b.totalAmount || 0)
        if (sort === 'oldest') {
          return new Date(a.createdAt || 0).getTime() - new Date(b.createdAt || 0).getTime()
        }
        return new Date(b.createdAt || 0).getTime() - new Date(a.createdAt || 0).getTime()
      })
  }, [bookings, searchKeyword, typeFilter, statusFilter, paymentFilter, sort])

  const pages = Math.max(1, Math.ceil(filtered.length / pageSize))
  const current = Math.min(page, pages)
  const visible = filtered.slice((current - 1) * pageSize, current * pageSize)

  const resetFilters = () => {
    setSearchKeyword('')
    setTypeFilter('all')
    setStatusFilter('all')
    setPaymentFilter('all')
    setSort('newest')
    setPage(1)
  }

  // ==========================================================================
  // DEDICATED SUB-PAGE: BOOKING DETAIL & MANAGEMENT PAGE (/admin/bookings/:code)
  // ==========================================================================
  if (isDetailPage) {
    const b = detailBooking
    const cancelled = b ? isCancelledStatus(b.bookingStatus) : false
    const paid = b ? isPaidStatus(b.paymentStatus) : false

    return (
      <main className="at-page at-modern">
        <header className="at-head">
          <div>
            <Link className="at-back" to="/admin/bookings">
              <i className="bi bi-arrow-left" /> Back to All Bookings
            </Link>
            <h1>Reservation Details: {code}</h1>
            <p>Inspect traveler contact profile, reserved line items, PayPal transaction status, and inventory slots.</p>
          </div>
          <div style={{ display: 'flex', gap: '10px', flexWrap: 'wrap' }}>
            <button
              type="button"
              className="at-secondary"
              onClick={() => window.print()}
            >
              <i className="bi bi-printer" /> Print Order Voucher
            </button>
          </div>
        </header>

        {error && (
          <p className="at-error" role="alert">
            <i className="bi bi-exclamation-triangle-fill" /> {error}
          </p>
        )}
        {notice && (
          <p
            style={{
              color: '#065f46',
              background: '#ecfdf5',
              border: '1px solid #a7f3d0',
              borderRadius: '10px',
              padding: '12px 16px',
              marginBottom: '18px',
              fontSize: '13px',
              fontWeight: 600,
            }}
          >
            <i className="bi bi-check-circle-fill" /> {notice}
          </p>
        )}

        {loadingDetail ? (
          <div className="at-panel">
            <p className="at-empty">Loading booking record {code}...</p>
          </div>
        ) : !b ? (
          <div className="at-panel">
            <div className="at-empty">
              <i className="bi bi-journal-x" />
              <h3>Booking not found</h3>
              <p>Could not locate booking code {code}.</p>
              <Link className="at-primary" to="/admin/bookings">
                Return to Bookings
              </Link>
            </div>
          </div>
        ) : (
          <>
            {/* Hero Banner */}
            <section className="at-detail-hero">
              <div className="at-detail-hero-main">
                <div className="at-detail-symbol">
                  <i className="bi bi-receipt-cutoff" />
                </div>
                <div>
                  <div className="at-detail-hero-meta">
                    <code>{b.bookingCode}</code>
                    <span className="at-service-badge">{b.bookingType}</span>
                    <span className={`at-status at-${paid ? 'active' : cancelled ? 'inactive' : 'active'}`}>
                      {b.bookingStatus}
                    </span>
                    <span
                      className="at-status"
                      style={{
                        background: paid ? '#e7f8f0' : cancelled ? '#fff1f0' : '#fef3c7',
                        color: paid ? '#168454' : cancelled ? '#b42318' : '#92400e',
                      }}
                    >
                      {b.paymentStatus}
                    </span>
                  </div>
                  <h2>{b.customerName}</h2>
                  <p>
                    <i className="bi bi-envelope" /> {b.customerEmail} · <i className="bi bi-telephone" />{' '}
                    {b.customerPhone}
                  </p>
                </div>
              </div>

              <div className="at-detail-price">
                <small>GRAND TOTAL ({b.paymentMethod || 'PAYPAL'})</small>
                <strong>{formatPrice(b.totalAmount)}</strong>
                <span>Service Date: {b.serviceStartDate}</span>
              </div>
            </section>

            {/* 2-Column Information Grid */}
            <div className="at-detail-grid">
              {/* Left Card: Customer & Reservation Metadata */}
              <section className="at-panel at-info-card">
                <div className="at-section-title">
                  <span>
                    <i className="bi bi-person-vcard" />
                  </span>
                  <div>
                    <h3>Traveler &amp; Booking Metadata</h3>
                    <p>Contact information and reservation timestamps.</p>
                  </div>
                </div>

                <div className="at-info-row">
                  <span>Booking Reference</span>
                  <strong>
                    <code>{b.bookingCode}</code>
                  </strong>
                </div>
                <div className="at-info-row">
                  <span>Lead Traveler Name</span>
                  <strong>{b.customerName}</strong>
                </div>
                <div className="at-info-row">
                  <span>Contact Phone</span>
                  <strong>{b.customerPhone}</strong>
                </div>
                <div className="at-info-row">
                  <span>Confirmation Email</span>
                  <strong>{b.customerEmail}</strong>
                </div>
                <div className="at-info-row">
                  <span>Service Start / Check-in</span>
                  <strong>{b.serviceStartDate}</strong>
                </div>
                <div className="at-info-row">
                  <span>Created At</span>
                  <strong>{formatDateTime(b.createdAt)}</strong>
                </div>
                {b.notes && (
                  <div className="at-info-row">
                    <span>Special Requests / Notes</span>
                    <strong>{b.notes}</strong>
                  </div>
                )}
              </section>

              {/* Right Card: Payment Breakdown & Admin Actions */}
              <section className="at-panel at-info-card">
                <div className="at-section-title">
                  <span>
                    <i className="bi bi-credit-card-2-front" />
                  </span>
                  <div>
                    <h3>Financial Summary &amp; Actions</h3>
                    <p>Payment verification and slot release controls.</p>
                  </div>
                </div>

                <div className="at-info-row">
                  <span>Payment Method</span>
                  <strong>{b.paymentMethod || 'PAYPAL'}</strong>
                </div>
                <div className="at-info-row">
                  <span>Payment Status</span>
                  <strong>{b.paymentStatus}</strong>
                </div>
                <div className="at-info-row">
                  <span>Subtotal Amount</span>
                  <strong>{formatPrice(b.subtotalAmount ?? b.totalAmount)}</strong>
                </div>
                <div className="at-info-row">
                  <span>Promotional Discount</span>
                  <strong style={{ color: '#168454' }}>
                    {b.discountAmount > 0 ? `−${formatPrice(b.discountAmount)}` : '$0.00'}
                  </strong>
                </div>
                <div className="at-info-row">
                  <span>Total Payable</span>
                  <strong className="at-price" style={{ fontSize: '18px' }}>
                    {formatPrice(b.totalAmount)}
                  </strong>
                </div>

                {!cancelled && (
                  <div style={{ marginTop: '20px', paddingTop: '18px', borderTop: '1px solid #edf1f4' }}>
                    <label
                      style={{
                        display: 'flex',
                        flexDirection: 'column',
                        gap: '8px',
                        fontSize: '12px',
                        fontWeight: 700,
                        color: '#526d80',
                        marginBottom: '12px',
                      }}
                    >
                      Cancellation Reason (logged &amp; sent to customer)
                      <input
                        type="text"
                        value={cancelReason}
                        onChange={(e) => setCancelReason(e.target.value)}
                        placeholder="Reason for cancelling reservation..."
                        style={{
                          minHeight: '40px',
                          padding: '8px 12px',
                          border: '1px solid #dce7ed',
                          borderRadius: '9px',
                          fontSize: '13px',
                        }}
                      />
                    </label>
                    <button
                      type="button"
                      onClick={() => handleCancelBooking(b.bookingCode, cancelReason)}
                      disabled={cancelling}
                      style={{
                        width: '100%',
                        minHeight: '43px',
                        borderRadius: '10px',
                        border: '1px solid #fecdca',
                        background: '#fff1f0',
                        color: '#b42318',
                        fontWeight: 750,
                        fontSize: '13px',
                        cursor: 'pointer',
                      }}
                    >
                      <i className="bi bi-x-circle" />{' '}
                      {cancelling ? 'Cancelling & Releasing Slots...' : 'Cancel Reservation & Release Inventory Slots'}
                    </button>
                  </div>
                )}
              </section>
            </div>

            {/* Line Items Table */}
            <section className="at-panel at-lower">
              <div className="at-list-heading">
                <div>
                  <h2>Reserved Line Items</h2>
                  <p>Detailed breakdown of rooms, tour departures, or transport seats included in this order.</p>
                </div>
                <span>{(b.details || []).length} item(s)</span>
              </div>

              <div className="at-table-wrap">
                <table className="at-table">
                  <thead>
                    <tr>
                      <th>Category</th>
                      <th>Service / Experience Name</th>
                      <th>Schedule / Stay Dates</th>
                      <th>Quantity</th>
                      <th>Unit Price</th>
                      <th>Line Total</th>
                    </tr>
                  </thead>
                  <tbody>
                    {(b.details || []).map((d, idx) => (
                      <tr key={d.detailId || idx}>
                        <td>
                          <span className="at-service-badge">{d.serviceCategory || b.bookingType}</span>
                        </td>
                        <td>
                          <strong>{d.tourName || d.routeName || d.itemName || d.serviceCategory}</strong>
                        </td>
                        <td>
                          {d.checkInDate
                            ? `${d.checkInDate}${d.checkOutDate ? ` → ${d.checkOutDate}` : ''}`
                            : b.serviceStartDate}
                        </td>
                        <td>
                          <strong>× {d.quantity}</strong>
                        </td>
                        <td>{formatPrice(d.unitPrice)}</td>
                        <td>
                          <strong className="at-price">
                            {formatPrice(d.lineTotal ?? d.quantity * d.unitPrice)}
                          </strong>
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            </section>
          </>
        )}
      </main>
    )
  }

  // ==========================================================================
  // MAIN LIST VIEW: BOOKINGS & ORDERS MANAGEMENT
  // ==========================================================================
  return (
    <main className="at-page at-modern">
      <header className="at-head">
        <div>
          <span className="at-kicker">OPERATIONS &amp; ORDERS / BOOKINGS</span>
          <h1>Bookings &amp; Reservations</h1>
          <p>Monitor live customer reservations, verify PayPal settlements, and release expired inventory holds.</p>
        </div>
        <button
          type="button"
          className="at-secondary"
          onClick={handleReleaseExpired}
          disabled={releasing}
        >
          <i className="bi bi-clock-history" />{' '}
          {releasing ? 'Releasing Expired Holds...' : 'Release Expired Holds'}
        </button>
      </header>

      {/* Stats Overview */}
      <section className="at-stats">
        {[
          ['Total Bookings', stats.total, 'bi-journal-bookmark'],
          ['Confirmed & Paid', stats.paidCount, 'bi-check-circle'],
          ['Pending / On Hold', stats.pendingCount, 'bi-hourglass-split'],
          ['Confirmed Revenue', formatPrice(stats.paidRevenue), 'bi-cash-stack'],
        ].map(([label, value, icon]) => (
          <div className="at-stat" key={label}>
            <span className="at-stat-icon">
              <i className={`bi ${icon}`} />
            </span>
            <div>
              <small>{label}</small>
              <strong>{value}</strong>
            </div>
          </div>
        ))}
      </section>

      <section className="at-panel">
        <div className="at-list-heading">
          <div>
            <h2>All Customer Reservations</h2>
            <p>Filter by booking code, traveler name, service type, or payment status.</p>
          </div>
          <span>{filtered.length} bookings</span>
        </div>

        <div
          className="at-filter-grid"
          style={{ gridTemplateColumns: 'minmax(200px, 1.6fr) repeat(4, minmax(130px, 1fr))' }}
        >
          <label className="at-search-field">
            <span>Search Customer / Code</span>
            <div>
              <i className="bi bi-search" />
              <input
                type="search"
                placeholder="BK code, traveler name, phone, email..."
                value={searchKeyword}
                onChange={(e) => {
                  setSearchKeyword(e.target.value)
                  setPage(1)
                }}
              />
            </div>
          </label>

          <label>
            <span>Service Type</span>
            <select
              value={typeFilter}
              onChange={(e) => {
                setTypeFilter(e.target.value)
                setPage(1)
              }}
            >
              <option value="all">All Types</option>
              <option value="TOUR">Tours</option>
              <option value="HOTEL">Stay &amp; Dining</option>
              <option value="TRANSPORT">Transport</option>
            </select>
          </label>

          <label>
            <span>Booking Status</span>
            <select
              value={statusFilter}
              onChange={(e) => {
                setStatusFilter(e.target.value)
                setPage(1)
              }}
            >
              <option value="all">All Statuses</option>
              <option value="Temporary Hold">Temporary Hold</option>
              <option value="Confirmed">Confirmed</option>
              <option value="Completed">Completed</option>
              <option value="Cancelled">Cancelled</option>
            </select>
          </label>

          <label>
            <span>Payment Status</span>
            <select
              value={paymentFilter}
              onChange={(e) => {
                setPaymentFilter(e.target.value)
                setPage(1)
              }}
            >
              <option value="all">All Payments</option>
              <option value="Paid">Paid</option>
              <option value="Pending Payment">Pending Payment</option>
              <option value="Payment Expired">Payment Expired</option>
            </select>
          </label>

          <label>
            <span>Sort By</span>
            <select
              value={sort}
              onChange={(e) => {
                setSort(e.target.value)
                setPage(1)
              }}
            >
              <option value="newest">Newest First</option>
              <option value="oldest">Oldest First</option>
              <option value="amountHigh">Amount High–Low</option>
              <option value="amountLow">Amount Low–High</option>
            </select>
          </label>
        </div>

        <div className="at-filter-note">
          <span>
            <i className="bi bi-info-circle" /> Click &quot;View &amp; Manage&quot; on any booking to open its full dedicated order management page.
          </span>
          <button type="button" onClick={resetFilters}>
            <i className="bi bi-arrow-counterclockwise" /> Reset filters
          </button>
        </div>

        {error && (
          <p className="at-error" role="alert">
            {error}
          </p>
        )}
        {notice && (
          <p
            style={{
              color: '#065f46',
              background: '#ecfdf5',
              border: '1px solid #a7f3d0',
              borderRadius: '10px',
              padding: '12px 16px',
              margin: '0 24px 16px',
              fontSize: '13px',
              fontWeight: 600,
            }}
          >
            <i className="bi bi-check-circle-fill" /> {notice}
          </p>
        )}

        {loading ? (
          <p className="at-empty">Loading bookings...</p>
        ) : visible.length === 0 ? (
          <div className="at-empty">
            <i className="bi bi-journal-x" />
            <h3>No bookings match your filters</h3>
            <p>Try clearing the search query or selecting another status.</p>
            <button type="button" className="at-secondary" onClick={resetFilters}>
              Clear filters
            </button>
          </div>
        ) : (
          <div className="at-table-wrap">
            <table className="at-table">
              <thead>
                <tr>
                  <th>Booking Reference</th>
                  <th>Customer</th>
                  <th>Service &amp; Type</th>
                  <th>Service Date</th>
                  <th>Qty</th>
                  <th>Total</th>
                  <th>Payment</th>
                  <th>Status</th>
                  <th>Actions</th>
                </tr>
              </thead>
              <tbody>
                {visible.map((b) => {
                  const totalQty =
                    (b.details || []).reduce((acc, d) => acc + (Number(d.quantity) || 1), 0) || 1
                  const firstDetail = b.details?.[0]
                  const itemTitle =
                    firstDetail?.tourName ||
                    firstDetail?.routeName ||
                    firstDetail?.itemName ||
                    b.bookingType
                  const paid = isPaidStatus(b.paymentStatus)
                  const cancelled = isCancelledStatus(b.bookingStatus)

                  return (
                    <tr key={b.bookingId || b.bookingCode}>
                      <td>
                        <Link
                          to={`/admin/bookings/${b.bookingCode}`}
                          style={{ textDecoration: 'none' }}
                        >
                          <code>{b.bookingCode}</code>
                        </Link>
                        <div style={{ fontSize: '11px', color: '#7c90a0', marginTop: '5px' }}>
                          {formatDateTime(b.createdAt)}
                        </div>
                      </td>
                      <td>
                        <strong>{b.customerName}</strong>
                        <div style={{ fontSize: '12px', color: '#6c8394' }}>{b.customerPhone}</div>
                      </td>
                      <td>
                        <span className="at-service-badge">{b.bookingType}</span>
                        <div
                          style={{
                            fontSize: '12px',
                            color: '#173b55',
                            fontWeight: 600,
                            marginTop: '4px',
                            maxWidth: '220px',
                          }}
                        >
                          {itemTitle}
                        </div>
                      </td>
                      <td>
                        <strong>{b.serviceStartDate || b.startDate}</strong>
                      </td>
                      <td>
                        <strong>× {totalQty}</strong>
                      </td>
                      <td>
                        <strong className="at-price">{formatPrice(b.totalAmount)}</strong>
                      </td>
                      <td>
                        <span
                          className="at-status"
                          style={{
                            background: paid ? '#e7f8f0' : cancelled ? '#f0f2f4' : '#fef3c7',
                            color: paid ? '#168454' : cancelled ? '#6d7d89' : '#92400e',
                          }}
                        >
                          {b.paymentStatus}
                        </span>
                      </td>
                      <td>
                        <span className={`at-status at-${paid ? 'active' : cancelled ? 'inactive' : 'active'}`}>
                          {b.bookingStatus}
                        </span>
                      </td>
                      <td>
                        <div className="at-actions">
                          <Link to={`/admin/bookings/${b.bookingCode}`}>View &amp; Manage</Link>
                          {!cancelled && (
                            <button
                              type="button"
                              onClick={() => handleCancelBooking(b.bookingCode, 'Cancelled by administrator')}
                            >
                              Cancel
                            </button>
                          )}
                        </div>
                      </td>
                    </tr>
                  )
                })}
              </tbody>
            </table>
          </div>
        )}

        <footer className="at-footer">
          <span>
            {filtered.length
              ? `Showing ${(current - 1) * pageSize + 1}–${Math.min(current * pageSize, filtered.length)} of ${filtered.length} bookings`
              : '0 bookings'}
          </span>
          <div className="at-page-controls">
            <label>
              Rows per page{' '}
              <select
                value={pageSize}
                onChange={(e) => {
                  setPageSize(Number(e.target.value))
                  setPage(1)
                }}
              >
                {PAGE_SIZES.map((n) => (
                  <option key={n} value={n}>
                    {n}
                  </option>
                ))}
              </select>
            </label>
            <button disabled={current === 1} onClick={() => setPage(1)} aria-label="First page">
              «
            </button>
            <button disabled={current === 1} onClick={() => setPage(current - 1)} aria-label="Previous page">
              ‹
            </button>
            <span>
              Page {current} of {pages}
            </span>
            <button disabled={current === pages} onClick={() => setPage(current + 1)} aria-label="Next page">
              ›
            </button>
            <button disabled={current === pages} onClick={() => setPage(pages)} aria-label="Last page">
              »
            </button>
          </div>
        </footer>
      </section>
    </main>
  )
}
