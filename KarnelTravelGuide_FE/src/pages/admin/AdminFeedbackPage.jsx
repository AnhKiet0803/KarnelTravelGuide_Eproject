import { useEffect, useMemo, useState } from 'react'
import { Link, useNavigate, useParams, useLocation } from 'react-router-dom'
import {
  deleteContact,
  deleteFeedback,
  listContacts,
  listFeedbacks,
  setContactResponded,
  setFeedbackApproval,
} from '../../api/adminApi.js'
import '../../styles/admin/AdminTours.css'

const PAGE_SIZES = [5, 10, 20]

function formatDate(value) {
  if (!value) return '—'
  const d = new Date(value)
  if (Number.isNaN(d.getTime())) return String(value)
  return d.toLocaleString('en-GB', {
    day: '2-digit',
    month: 'short',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit',
  })
}

export default function AdminFeedbackPage() {
  const { contactId } = useParams()
  const location = useLocation()
  const navigate = useNavigate()

  const isRespondPage = Boolean(contactId) && location.pathname.includes('/admin/feedbacks/contact/')

  const [tab, setTab] = useState('feedbacks')
  const [feedbacks, setFeedbacks] = useState([])
  const [contacts, setContacts] = useState([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState('')
  const [notice, setNotice] = useState('')

  // Filters & Pagination
  const [query, setQuery] = useState('')
  const [statusFilter, setStatusFilter] = useState('all')
  const [ratingFilter, setRatingFilter] = useState('all')
  const [pageSize, setPageSize] = useState(10)
  const [page, setPage] = useState(1)

  // Dedicated Contact Reply Page State
  const [replyMessage, setReplyMessage] = useState(
    'Thank you for reaching out to Karnel Travel Guide! Our travel specialist has reviewed your inquiry and prepared the details requested below.'
  )
  const [sendingReply, setSendingReply] = useState(false)

  useEffect(() => {
    loadAll()
  }, [])

  useEffect(() => {
    if (isRespondPage) {
      setTab('contacts')
    }
  }, [isRespondPage])

  async function loadAll() {
    setLoading(true)
    setError('')
    try {
      const [fbRes, ctRes] = await Promise.all([
        listFeedbacks({ page: 1, pageSize: 500 }),
        listContacts({ page: 1, pageSize: 500 }),
      ])
      setFeedbacks(fbRes?.allItems || fbRes?.items || [])
      setContacts(ctRes?.allItems || ctRes?.items || [])
    } catch (err) {
      setError(err.message || 'Failed to load feedbacks & contact requests.')
    } finally {
      setLoading(false)
    }
  }

  async function handleToggleFeedbackApproval(item) {
    setError('')
    setNotice('')
    const nextApproved = !item.isApproved
    try {
      await setFeedbackApproval(item.feedbackId, nextApproved)
      setNotice(
        nextApproved
          ? `Feedback #${item.feedbackId} by ${item.fullName} is now Approved and visible on the website.`
          : `Feedback #${item.feedbackId} by ${item.fullName} has been hidden from public view (record preserved).`
      )
      await loadAll()
    } catch (err) {
      setError(err.message || 'Failed to update feedback status.')
    }
  }

  async function handleDeleteFeedback(item) {
    if (!window.confirm(`Permanently delete feedback from "${item.fullName}"?`)) return
    setError('')
    setNotice('')
    try {
      await deleteFeedback(item.feedbackId)
      setNotice(`Deleted feedback #${item.feedbackId}.`)
      await loadAll()
    } catch (err) {
      setError(err.message || 'Failed to delete feedback.')
    }
  }

  async function handleToggleContactStatus(item) {
    setError('')
    setNotice('')
    const nextState = !item.isResponded
    try {
      await setContactResponded(item.contactId, nextState)
      setNotice(
        nextState
          ? `Contact inquiry #${item.contactId} marked as Responded and confirmation email dispatched.`
          : `Contact inquiry #${item.contactId} marked as Pending.`
      )
      await loadAll()
    } catch (err) {
      setError(err.message || 'Failed to update contact status.')
    }
  }

  async function handleSendCustomReply(e) {
    e.preventDefault()
    if (!contactId || !replyMessage.trim()) return
    setSendingReply(true)
    setError('')
    try {
      await setContactResponded(contactId, true, replyMessage.trim())
      await loadAll()
      navigate('/admin/feedbacks')
    } catch (err) {
      setError(err.message || 'Failed to send reply email.')
    } finally {
      setSendingReply(false)
    }
  }

  async function handleDeleteContact(item) {
    if (!window.confirm(`Delete contact inquiry from "${item.fullName}"?`)) return
    setError('')
    setNotice('')
    try {
      await deleteContact(item.contactId)
      setNotice(`Removed contact inquiry from ${item.fullName}.`)
      await loadAll()
    } catch (err) {
      setError(err.message || 'Failed to delete contact inquiry.')
    }
  }

  // ==========================================================================
  // DEDICATED SUB-PAGE: CONTACT INQUIRY VIEW & EMAIL RESPONSE PAGE
  // ==========================================================================
  if (isRespondPage) {
    const currentContact = contacts.find((c) => String(c.contactId) === String(contactId))

    return (
      <main className="at-page at-modern">
        <header className="at-head">
          <div>
            <Link className="at-back" to="/admin/feedbacks">
              <i className="bi bi-arrow-left" /> Back to Feedback &amp; Contact
            </Link>
            <h1>Respond to Customer Inquiry #{contactId}</h1>
            <p>Review the customer message and dispatch an official email response via Karnel Travel Guide SMTP.</p>
          </div>
        </header>

        {loading ? (
          <div className="at-panel">
            <p className="at-empty">Loading contact inquiry...</p>
          </div>
        ) : !currentContact ? (
          <div className="at-panel">
            <div className="at-empty">
              <i className="bi bi-envelope-x" />
              <h3>Contact inquiry not found</h3>
              <Link className="at-primary" to="/admin/feedbacks">
                Return to Contact Requests
              </Link>
            </div>
          </div>
        ) : (
          <>
            <section className="at-detail-hero">
              <div className="at-detail-hero-main">
                <div className="at-detail-symbol">
                  <i className="bi bi-envelope-paper-heart" />
                </div>
                <div>
                  <div className="at-detail-hero-meta">
                    <code>INQ-#{currentContact.contactId}</code>
                    <span className={`at-status at-${currentContact.isResponded ? 'active' : 'inactive'}`}>
                      {currentContact.isResponded ? 'Responded' : 'Awaiting Response'}
                    </span>
                    <span className="at-service-badge">{formatDate(currentContact.createdAt)}</span>
                  </div>
                  <h2>{currentContact.subject || 'General Travel Inquiry'}</h2>
                  <p>
                    From: <strong>{currentContact.fullName}</strong> ({currentContact.email}
                    {currentContact.phone ? ` · ${currentContact.phone}` : ''})
                  </p>
                </div>
              </div>
            </section>

            <div className="at-detail-grid">
              {/* Left: Customer Original Message */}
              <section className="at-panel at-info-card">
                <div className="at-section-title">
                  <span>
                    <i className="bi bi-chat-left-text" />
                  </span>
                  <div>
                    <h3>Customer Inquiry Message</h3>
                    <p>Submitted via the public Contact Us page.</p>
                  </div>
                </div>

                <div className="at-info-row">
                  <span>Customer Name</span>
                  <strong>{currentContact.fullName}</strong>
                </div>
                <div className="at-info-row">
                  <span>Email Address</span>
                  <strong>{currentContact.email}</strong>
                </div>
                <div className="at-info-row">
                  <span>Phone Number</span>
                  <strong>{currentContact.phone || 'Not provided'}</strong>
                </div>
                <div className="at-info-row">
                  <span>Subject</span>
                  <strong>{currentContact.subject || 'General Inquiry'}</strong>
                </div>

                <div
                  style={{
                    marginTop: '16px',
                    padding: '16px',
                    background: '#f6fafb',
                    border: '1px solid #e3ebf0',
                    borderRadius: '12px',
                    fontSize: '14px',
                    lineHeight: 1.65,
                    color: '#173b55',
                    whiteSpace: 'pre-line',
                  }}
                >
                  {currentContact.message}
                </div>
              </section>

              {/* Right: Compose Official Reply Email */}
              <form className="at-panel at-form" onSubmit={handleSendCustomReply}>
                <div className="at-section-title">
                  <span>
                    <i className="bi bi-send-check" />
                  </span>
                  <div>
                    <h3>Compose Email Response</h3>
                    <p>Sends an email to {currentContact.email} and marks inquiry as Responded.</p>
                  </div>
                </div>

                {error && (
                  <p className="at-error" role="alert">
                    {error}
                  </p>
                )}

                <div className="at-form-grid">
                  <label className="at-wide">
                    Recipient Email
                    <input type="text" readOnly value={`${currentContact.fullName} <${currentContact.email}>`} />
                  </label>

                  <label className="at-wide">
                    Response Message *
                    <textarea
                      rows="6"
                      required
                      value={replyMessage}
                      onChange={(e) => setReplyMessage(e.target.value)}
                      placeholder="Write your personalized travel advice or quotation..."
                    />
                  </label>
                </div>

                <div className="at-form-actions">
                  <Link className="at-secondary" to="/admin/feedbacks">
                    Cancel
                  </Link>
                  <button type="submit" className="at-primary" disabled={sendingReply}>
                    <i className="bi bi-send" />{' '}
                    {sendingReply ? 'Sending Email...' : 'Send Email & Mark Responded'}
                  </button>
                </div>
              </form>
            </div>
          </>
        )}
      </main>
    )
  }

  // ==========================================================================
  // MAIN LIST VIEW: CUSTOMER FEEDBACKS & CONTACT REQUESTS
  // ==========================================================================
  const approvedCount = feedbacks.filter((f) => f.isApproved).length
  const pendingFbCount = feedbacks.length - approvedCount
  const unansweredContacts = contacts.filter((c) => !c.isResponded).length

  const filteredFeedbacks = useMemo(() => {
    const q = query.trim().toLowerCase()
    return feedbacks.filter((item) => {
      const matchesQ =
        !q ||
        `${item.fullName || ''} ${item.email || ''} ${item.title || ''} ${item.content || ''} ${item.targetType || ''}`
          .toLowerCase()
          .includes(q)
      const matchesSt =
        statusFilter === 'all' ||
        (statusFilter === 'approved' ? Boolean(item.isApproved) : !item.isApproved)
      const matchesRating =
        ratingFilter === 'all' || Number(item.rating) === Number(ratingFilter)
      return matchesQ && matchesSt && matchesRating
    })
  }, [feedbacks, query, statusFilter, ratingFilter])

  const filteredContacts = useMemo(() => {
    const q = query.trim().toLowerCase()
    return contacts.filter((item) => {
      const matchesQ =
        !q ||
        `${item.fullName || ''} ${item.email || ''} ${item.phone || ''} ${item.subject || ''} ${item.message || ''}`
          .toLowerCase()
          .includes(q)
      const matchesSt =
        statusFilter === 'all' ||
        (statusFilter === 'responded' ? Boolean(item.isResponded) : !item.isResponded)
      return matchesQ && matchesSt
    })
  }, [contacts, query, statusFilter])

  const activeList = tab === 'feedbacks' ? filteredFeedbacks : filteredContacts
  const pages = Math.max(1, Math.ceil(activeList.length / pageSize))
  const current = Math.min(page, pages)
  const visible = activeList.slice((current - 1) * pageSize, current * pageSize)

  const resetFilters = () => {
    setQuery('')
    setStatusFilter('all')
    setRatingFilter('all')
    setPage(1)
  }

  return (
    <main className="at-page at-modern">
      <header className="at-head">
        <div>
          <span className="at-kicker">CUSTOMER RELATIONS / REVIEWS &amp; INQUIRIES</span>
          <h1>Feedback &amp; Contact Requests</h1>
          <p>Moderate customer reviews, publish testimonials, and respond to traveler contact inquiries.</p>
        </div>
        <button type="button" className="at-secondary" onClick={loadAll}>
          <i className="bi bi-arrow-clockwise" /> Refresh Data
        </button>
      </header>

      {/* KPI Stats */}
      <section className="at-stats">
        {[
          ['Total Reviews', feedbacks.length, 'bi-star-half'],
          ['Published Reviews', approvedCount, 'bi-patch-check'],
          ['Pending Moderation', pendingFbCount, 'bi-hourglass-split'],
          ['Unanswered Contacts', unansweredContacts, 'bi-envelope-exclamation'],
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
        {/* Section Tabs */}
        <div
          style={{
            display: 'flex',
            justifyContent: 'space-between',
            alignItems: 'center',
            flexWrap: 'wrap',
            gap: '12px',
            padding: '20px 24px 0',
            borderBottom: '1px solid #e3ebf0',
          }}
        >
          <div style={{ display: 'flex', gap: '8px', flexWrap: 'wrap' }}>
            <button
              type="button"
              onClick={() => {
                setTab('feedbacks')
                setStatusFilter('all')
                setPage(1)
              }}
              style={{
                border: 'none',
                borderBottom: tab === 'feedbacks' ? '3px solid #079b98' : '3px solid transparent',
                background: tab === 'feedbacks' ? '#eaf7f6' : 'transparent',
                color: tab === 'feedbacks' ? '#078b89' : '#526d80',
                padding: '12px 18px',
                borderRadius: '10px 10px 0 0',
                fontWeight: 750,
                fontSize: '13px',
                cursor: 'pointer',
                display: 'inline-flex',
                alignItems: 'center',
                gap: '8px',
              }}
            >
              <i className="bi bi-chat-heart" />
              Customer Reviews &amp; Ratings ({feedbacks.length})
            </button>

            <button
              type="button"
              onClick={() => {
                setTab('contacts')
                setStatusFilter('all')
                setPage(1)
              }}
              style={{
                border: 'none',
                borderBottom: tab === 'contacts' ? '3px solid #079b98' : '3px solid transparent',
                background: tab === 'contacts' ? '#eaf7f6' : 'transparent',
                color: tab === 'contacts' ? '#078b89' : '#526d80',
                padding: '12px 18px',
                borderRadius: '10px 10px 0 0',
                fontWeight: 750,
                fontSize: '13px',
                cursor: 'pointer',
                display: 'inline-flex',
                alignItems: 'center',
                gap: '8px',
              }}
            >
              <i className="bi bi-envelope-paper" />
              Contact Inquiries ({contacts.length})
            </button>
          </div>
        </div>

        {/* Filter Grid */}
        <div
          className="at-filter-grid"
          style={{
            gridTemplateColumns:
              tab === 'feedbacks'
                ? 'minmax(220px, 2fr) minmax(150px, 1fr) minmax(150px, 1fr) auto'
                : 'minmax(240px, 2fr) minmax(180px, 1fr) auto',
            alignItems: 'end',
            paddingBottom: '18px',
          }}
        >
          <label className="at-search-field">
            <span>Search</span>
            <div>
              <i className="bi bi-search" />
              <input
                type="search"
                placeholder={
                  tab === 'feedbacks'
                    ? 'Search customer name, email, review title or content...'
                    : 'Search customer name, email, phone, subject...'
                }
                value={query}
                onChange={(e) => {
                  setQuery(e.target.value)
                  setPage(1)
                }}
              />
            </div>
          </label>

          <label>
            <span>Status</span>
            {tab === 'feedbacks' ? (
              <select
                value={statusFilter}
                onChange={(e) => {
                  setStatusFilter(e.target.value)
                  setPage(1)
                }}
              >
                <option value="all">All Statuses</option>
                <option value="approved">Approved (Public)</option>
                <option value="pending">Pending / Hidden</option>
              </select>
            ) : (
              <select
                value={statusFilter}
                onChange={(e) => {
                  setStatusFilter(e.target.value)
                  setPage(1)
                }}
              >
                <option value="all">All Inquiries</option>
                <option value="pending">Pending Response</option>
                <option value="responded">Responded</option>
              </select>
            )}
          </label>

          {tab === 'feedbacks' && (
            <label>
              <span>Star Rating</span>
              <select
                value={ratingFilter}
                onChange={(e) => {
                  setRatingFilter(e.target.value)
                  setPage(1)
                }}
              >
                <option value="all">All Ratings</option>
                <option value="5">5 Stars (★★★★★)</option>
                <option value="4">4 Stars (★★★★☆)</option>
                <option value="3">3 Stars (★★★☆☆)</option>
                <option value="2">2 Stars (★★☆☆☆)</option>
                <option value="1">1 Star (★☆☆☆☆)</option>
              </select>
            </label>
          )}

          <div>
            <button type="button" className="at-secondary" onClick={resetFilters}>
              <i className="bi bi-arrow-counterclockwise" /> Reset
            </button>
          </div>
        </div>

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
              margin: '0 24px 16px',
              fontSize: '13px',
              fontWeight: 600,
            }}
          >
            <i className="bi bi-check-circle-fill" /> {notice}
          </p>
        )}

        {loading ? (
          <p className="at-empty">Loading records...</p>
        ) : visible.length === 0 ? (
          <div className="at-empty">
            <i className="bi bi-chat-square-dots" />
            <h3>No records match your filters</h3>
            <p>Try clearing the search query or changing the status filter.</p>
          </div>
        ) : (
          <div className="at-table-wrap">
            {tab === 'feedbacks' ? (
              <table className="at-table">
                <thead>
                  <tr>
                    <th>Customer</th>
                    <th>Target</th>
                    <th>Rating</th>
                    <th>Review Title &amp; Content</th>
                    <th>Submitted</th>
                    <th>Status</th>
                    <th>Actions</th>
                  </tr>
                </thead>
                <tbody>
                  {visible.map((item) => (
                    <tr key={item.feedbackId}>
                      <td>
                        <strong>{item.fullName}</strong>
                        <div style={{ fontSize: '12px', color: '#6c8394' }}>{item.email}</div>
                      </td>
                      <td>
                        <span className="at-service-badge">
                          {item.targetType || 'GENERAL'}
                          {item.targetId ? ` #${item.targetId}` : ''}
                        </span>
                      </td>
                      <td>
                        <span style={{ color: '#f59e0b', fontWeight: 700, whiteSpace: 'nowrap' }}>
                          {'★'.repeat(Math.min(5, Math.max(1, Number(item.rating) || 5)))}
                        </span>{' '}
                        <small style={{ color: '#698092' }}>({item.rating || 5}/5)</small>
                      </td>
                      <td style={{ maxWidth: '340px' }}>
                        {item.title && (
                          <div style={{ fontWeight: 750, color: '#123b5d', marginBottom: '4px' }}>
                            {item.title}
                          </div>
                        )}
                        <div style={{ color: '#526d80', lineHeight: 1.5 }}>{item.content}</div>
                      </td>
                      <td style={{ whiteSpace: 'nowrap', fontSize: '12px', color: '#6c8394' }}>
                        {formatDate(item.createdAt)}
                      </td>
                      <td>
                        <span className={`at-status at-${item.isApproved ? 'active' : 'inactive'}`}>
                          {item.isApproved ? 'Approved' : 'Hidden / Pending'}
                        </span>
                      </td>
                      <td>
                        <div className="at-actions">
                          <a
                            href="#toggle-approve"
                            onClick={(e) => {
                              e.preventDefault()
                              handleToggleFeedbackApproval(item)
                            }}
                          >
                            {item.isApproved ? 'Hide Review' : 'Approve'}
                          </a>
                          <button type="button" onClick={() => handleDeleteFeedback(item)}>
                            Delete
                          </button>
                        </div>
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            ) : (
              <table className="at-table">
                <thead>
                  <tr>
                    <th>Customer</th>
                    <th>Contact Details</th>
                    <th>Subject &amp; Inquiry Message</th>
                    <th>Submitted</th>
                    <th>Status</th>
                    <th>Actions</th>
                  </tr>
                </thead>
                <tbody>
                  {visible.map((item) => (
                    <tr key={item.contactId}>
                      <td>
                        <strong>{item.fullName}</strong>
                        <div style={{ fontSize: '11px', color: '#7c90a0' }}>
                          <code>INQ-#{item.contactId}</code>
                        </div>
                      </td>
                      <td>
                        <div>{item.email}</div>
                        {item.phone && (
                          <div style={{ fontSize: '12px', color: '#6c8394' }}>{item.phone}</div>
                        )}
                      </td>
                      <td style={{ maxWidth: '360px' }}>
                        {item.subject && (
                          <div style={{ fontWeight: 750, color: '#123b5d', marginBottom: '4px' }}>
                            {item.subject}
                          </div>
                        )}
                        <div style={{ color: '#526d80', lineHeight: 1.5 }}>{item.message}</div>
                      </td>
                      <td style={{ whiteSpace: 'nowrap', fontSize: '12px', color: '#6c8394' }}>
                        {formatDate(item.createdAt)}
                      </td>
                      <td>
                        <span className={`at-status at-${item.isResponded ? 'active' : 'inactive'}`}>
                          {item.isResponded ? 'Responded' : 'Not Handled'}
                        </span>
                      </td>
                      <td>
                        <div className="at-actions">
                          <Link to={`/admin/feedbacks/contact/${item.contactId}`}>
                            Reply via Email
                          </Link>
                          <a
                            href="#toggle-responded"
                            onClick={(e) => {
                              e.preventDefault()
                              handleToggleContactStatus(item)
                            }}
                          >
                            {item.isResponded ? 'Unmark' : 'Mark Responded'}
                          </a>
                          <button type="button" onClick={() => handleDeleteContact(item)}>
                            Delete
                          </button>
                        </div>
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            )}
          </div>
        )}

        <footer className="at-footer">
          <span>
            {activeList.length
              ? `Showing ${(current - 1) * pageSize + 1}–${Math.min(current * pageSize, activeList.length)} of ${activeList.length} records`
              : '0 records'}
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
