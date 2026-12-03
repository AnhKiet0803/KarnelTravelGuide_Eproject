import { useEffect, useState } from 'react'
import { Link } from 'react-router-dom'
import { adminListBookings } from '../../api/bookingApi.js'
import { listSystemLogs, listUsers } from '../../api/adminApi.js'
import { fetchRemoteSpots } from '../../data/adminTouristSpotsStore.js'
import { listTours } from '../../data/adminToursStore.js'
import { getServices } from '../../api/servicesApi.js'
import { getRoutes } from '../../api/transportApi.js'
import '../../components/admin.css'
import '../../styles/admin/AdminDashboard.css'

export default function AdminDashboardPage() {
  const [loading, setLoading] = useState(true)
  const [stats, setStats] = useState({
    totalBookings: 0,
    paidBookings: 0,
    totalRevenueUsd: 0,
    totalSpots: 0,
    totalTours: 0,
    totalProviders: 0,
    totalRoutes: 0,
    totalUsers: 0,
  })
  const [recentBookings, setRecentBookings] = useState([])
  const [recentLogs, setRecentLogs] = useState([])

  useEffect(() => {
    loadDashboardData()
  }, [])

  async function loadDashboardData() {
    setLoading(true)
    try {
      const [bookingsRes, logsRes, usersRes, toursRes, spotsRes, providersRes, routesRes] = await Promise.allSettled([
        adminListBookings({ page: 1, pageSize: 100 }),
        listSystemLogs(10),
        listUsers({ page: 1, pageSize: 50 }),
        listTours(),
        fetchRemoteSpots(),
        getServices(),
        getRoutes(),
      ])

      let bookingItems = []
      let totalCount = 0
      if (bookingsRes.status === 'fulfilled' && bookingsRes.value) {
        const val = bookingsRes.value
        bookingItems = Array.isArray(val) ? val : (val.items || [])
        totalCount = val.totalItems || val.total || bookingItems.length
      }

      const isBookingPaid = (b) => {
        const pStatus = String(b.paymentStatus || b.PaymentStatus || '').trim().toLowerCase()
        const bStatus = String(b.bookingStatus || b.BookingStatus || '').trim().toLowerCase()
        return (
          pStatus.includes('paid') ||
          pStatus.includes('đã thanh toán') ||
          bStatus.includes('paid') ||
          bStatus.includes('đã thanh toán') ||
          bStatus.includes('xác nhận') ||
          bStatus.includes('confirm')
        )
      }

      const paidBookingsList = bookingItems.filter(isBookingPaid)
      const paidCount = paidBookingsList.length
      const revenue = paidBookingsList.reduce((acc, b) => acc + Number(b.totalAmount ?? b.TotalAmount ?? 0), 0)

      const spotsCount = spotsRes.status === 'fulfilled' && Array.isArray(spotsRes.value) ? spotsRes.value.length : 0
      const toursCount = toursRes.status === 'fulfilled' && Array.isArray(toursRes.value) ? toursRes.value.length : 0
      const providersCount = providersRes.status === 'fulfilled' && Array.isArray(providersRes.value) ? providersRes.value.length : 0
      const routesCount = routesRes.status === 'fulfilled' && Array.isArray(routesRes.value) ? routesRes.value.length : 0
      const usersVal = usersRes.status === 'fulfilled' ? usersRes.value : null
      const usersCount = usersVal?.total ?? usersVal?.totalItems ?? (Array.isArray(usersVal) ? usersVal.length : (usersVal?.items?.length || 0))

      setStats({
        totalBookings: totalCount,
        paidBookings: paidCount,
        totalRevenueUsd: revenue,
        totalSpots: spotsCount,
        totalTours: toursCount,
        totalProviders: providersCount,
        totalRoutes: routesCount,
        totalUsers: usersCount,
      })

      setRecentBookings(bookingItems.slice(0, 6))

      if (logsRes.status === 'fulfilled' && logsRes.value) {
        const logsList = Array.isArray(logsRes.value) ? logsRes.value : (logsRes.value.items || [])
        setRecentLogs(logsList.slice(0, 6))
      }
    } catch {
      // Fallback silently
    } finally {
      setLoading(false)
    }
  }

  function formatMoney(amount) {
    return new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD' }).format(Number(amount) || 0)
  }

  const quickLinks = [
    { to: '/admin/spots', icon: 'bi-compass', label: 'Destinations', count: stats.totalSpots, tone: 'teal' },
    { to: '/admin/tours', icon: 'bi-map', label: 'Tour Packages', count: stats.totalTours, tone: 'blue' },
    { to: '/admin/promotions', icon: 'bi-tag', label: 'Promotions', count: 'Live', tone: 'amber' },
    { to: '/admin/providers', icon: 'bi-building', label: 'Stays & Dining', count: stats.totalProviders, tone: 'purple' },
    { to: '/admin/transport', icon: 'bi-bus-front', label: 'Transport Routes', count: stats.totalRoutes, tone: 'teal' },
    { to: '/admin/users', icon: 'bi-people', label: 'User Accounts', count: stats.totalUsers, tone: 'navy' },
  ]

  return (
    <div className="kad-page">
      {/* Header */}
      <header className="kad-header">
        <div>
          <span className="kad-kicker">KARNEL TRAVEL GUIDE · OPERATIONS</span>
          <h1>Admin Dashboard</h1>
          <p>Live overview of reservations, PayPal revenue, and platform inventory.</p>
        </div>

        <div className="kad-header-actions">
          <button
            type="button"
            className="kad-btn-outline"
            onClick={loadDashboardData}
            disabled={loading}
          >
            <i className={`bi bi-arrow-clockwise ${loading ? 'kad-spin' : ''}`}></i>
            {loading ? 'Syncing...' : 'Refresh'}
          </button>
          <Link to="/admin/tours/new" className="kad-btn-primary">
            <i className="bi bi-plus-lg"></i> New Tour
          </Link>
          <Link to="/admin/spots/new" className="kad-btn-navy">
            <i className="bi bi-plus-lg"></i> New Destination
          </Link>
        </div>
      </header>

      {/* KPI Cards */}
      <section className="kad-kpi-grid">
        <article className="kad-kpi-card">
          <div className="kad-kpi-top">
            <span>Total Bookings</span>
            <div className="kad-kpi-icon blue"><i className="bi bi-calendar2-check"></i></div>
          </div>
          <strong className="kad-kpi-num">{stats.totalBookings}</strong>
          <div className="kad-kpi-sub ok">
            <i className="bi bi-check-circle-fill"></i> {stats.paidBookings} confirmed & paid
          </div>
        </article>

        <article className="kad-kpi-card">
          <div className="kad-kpi-top">
            <span>Confirmed Revenue</span>
            <div className="kad-kpi-icon teal"><i className="bi bi-currency-dollar"></i></div>
          </div>
          <strong className="kad-kpi-num teal">{formatMoney(stats.totalRevenueUsd)}</strong>
          <div className="kad-kpi-sub">
            <i className="bi bi-shield-check"></i> Verified PayPal & Cash
          </div>
        </article>

        <article className="kad-kpi-card">
          <div className="kad-kpi-top">
            <span>Tours & Destinations</span>
            <div className="kad-kpi-icon purple"><i className="bi bi-geo-alt"></i></div>
          </div>
          <strong className="kad-kpi-num">{stats.totalTours} Tours</strong>
          <div className="kad-kpi-sub">
            {stats.totalSpots} sights across 63 provinces
          </div>
        </article>

        <article className="kad-kpi-card">
          <div className="kad-kpi-top">
            <span>Users & Partners</span>
            <div className="kad-kpi-icon amber"><i className="bi bi-people"></i></div>
          </div>
          <strong className="kad-kpi-num">{stats.totalUsers} Accounts</strong>
          <div className="kad-kpi-sub">
            {stats.totalProviders} stays · {stats.totalRoutes} routes
          </div>
        </article>
      </section>

      {/* Main Content Grid */}
      <div className="kad-main-grid">
        {/* Left: Recent Bookings */}
        <section className="kad-panel">
          <div className="kad-panel-head">
            <div>
              <h2>Recent Client Reservations</h2>
              <span>Latest bookings across Tours, Stays & Transport</span>
            </div>
            <Link to="/admin/bookings" className="kad-link">
              View all &rarr;
            </Link>
          </div>

          {loading ? (
            <div className="kad-empty">Loading reservations...</div>
          ) : recentBookings.length === 0 ? (
            <div className="kad-empty">
              <i className="bi bi-inbox"></i>
              <p>No reservations logged yet.</p>
            </div>
          ) : (
            <div className="kad-table-wrap">
              <table className="kad-table">
                <thead>
                  <tr>
                    <th>Code</th>
                    <th>Customer</th>
                    <th>Type</th>
                    <th>Service Date</th>
                    <th className="num">Amount</th>
                    <th>Status</th>
                  </tr>
                </thead>
                <tbody>
                  {recentBookings.map((b) => {
                    const code = b.bookingCode || b.BookingCode || `#${b.bookingId || b.BookingId}`
                    const name = b.customerName || b.CustomerName || 'Guest'
                    const type = String(b.bookingType || b.BookingType || 'TOUR').toUpperCase()
                    const date = b.serviceStartDate || b.ServiceStartDate || b.createdAt || ''
                    const amt = b.totalAmount ?? b.TotalAmount ?? 0
                    const bStatus = String(b.bookingStatus || b.BookingStatus || '').toLowerCase()
                    const pStatus = String(b.paymentStatus || b.PaymentStatus || '').toLowerCase()

                    const isCancelled = bStatus.includes('cancel') || bStatus.includes('hủy') || pStatus.includes('expired') || pStatus.includes('hết hạn')
                    const isPaid = !isCancelled && (pStatus.includes('paid') || pStatus.includes('đã thanh toán') || bStatus.includes('xác nhận') || bStatus.includes('confirm'))

                    const statusCls = isPaid ? 'paid' : isCancelled ? 'cancelled' : 'hold'
                    const displayStatus = isPaid ? 'Confirmed' : isCancelled ? 'Cancelled' : 'On Hold'

                    return (
                      <tr key={code}>
                        <td><span className="kad-code">{code}</span></td>
                        <td className="kad-customer">{name}</td>
                        <td><span className={`kad-type-pill ${type.toLowerCase()}`}>{type}</span></td>
                        <td className="kad-muted">{String(date).slice(0, 10)}</td>
                        <td className="num kad-amount">{formatMoney(amt)}</td>
                        <td><span className={`kad-status-pill ${statusCls}`}>{displayStatus}</span></td>
                      </tr>
                    )
                  })}
                </tbody>
              </table>
            </div>
          )}
        </section>

        {/* Right: Quick Navigation + Audit Trail */}
        <aside className="kad-side-col">
          <section className="kad-panel">
            <div className="kad-panel-head">
              <h2>Quick Navigation</h2>
            </div>
            <div className="kad-quick-grid">
              {quickLinks.map((item) => (
                <Link key={item.to} to={item.to} className="kad-quick-tile">
                  <span className={`kad-quick-icon ${item.tone}`}>
                    <i className={`bi ${item.icon}`}></i>
                  </span>
                  <div className="kad-quick-text">
                    <strong>{item.label}</strong>
                    <small>{item.count}</small>
                  </div>
                </Link>
              ))}
            </div>
          </section>

          <section className="kad-panel">
            <div className="kad-panel-head">
              <h2>System Audit Trail</h2>
              <Link to="/admin/backup" className="kad-link">Logs &rarr;</Link>
            </div>

            {recentLogs.length === 0 ? (
              <p className="kad-muted-sm">No system events recorded.</p>
            ) : (
              <div className="kad-timeline">
                {recentLogs.map((log, idx) => (
                  <div key={log.logId || idx} className="kad-timeline-item">
                    <span className="kad-dot" />
                    <div className="kad-timeline-body">
                      <div className="kad-timeline-top">
                        <strong>{log.actionType || 'EVENT'}</strong>
                        <small>{String(log.createdAt || '').slice(11, 19)}</small>
                      </div>
                      <p>{log.actionDescription || 'Operation performed'}</p>
                    </div>
                  </div>
                ))}
              </div>
            )}
          </section>
        </aside>
      </div>
    </div>
  )
}