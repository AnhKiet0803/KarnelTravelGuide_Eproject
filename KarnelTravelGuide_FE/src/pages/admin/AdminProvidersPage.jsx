import { useEffect, useMemo, useState } from 'react'
import { Link, useNavigate, useParams, useLocation } from 'react-router-dom'
import {
  getServices,
  getLocations,
  createService,
  updateService,
  deleteService,
  createServiceItem,
  updateServiceItem,
  deleteServiceItem,
  getServiceById,
} from '../../api/servicesApi.js'
import '../../styles/admin/AdminTours.css'

const PAGE_SIZES = [5, 10, 20]

const EMPTY_PROVIDER = {
  providerName: '',
  serviceType: 'Hotel',
  locationId: 1,
  starRating: 5,
  address: '',
  phone: '',
  website: '',
  minPrice: 80,
  maxPrice: 350,
  shortIntro: '',
  description: '',
  amenities: 'Free Wi-Fi, Infinity Pool, Spa & Wellness, Restaurant, 24/7 Front Desk',
  checkInOutPolicy: 'Check-in: 14:00 · Check-out: 12:00',
  imageUrl: '',
  isActive: true,
}

const EMPTY_ITEM = {
  itemName: '',
  description: '1 King Bed · Free Breakfast · Mountain/Ocean View',
  capacity: 2,
  price: 120,
  totalQuantity: 10,
  imageUrl: '',
  isAvailable: true,
}

function formatPrice(num) {
  if (num == null || num === '') return '$0.00'
  const n = Number(num)
  if (n < 5000) return new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD' }).format(n)
  return Number(num).toLocaleString('en-US') + ' VND'
}

export default function AdminProvidersPage() {
  const { id } = useParams()
  const location = useLocation()
  const navigate = useNavigate()

  // Determine current dedicated sub-page view from URL or local state
  const isNewRoute = location.pathname.endsWith('/admin/providers/new')
  const isEditRoute = Boolean(id) && location.pathname.endsWith('/edit')
  const isRoomsRoute = Boolean(id) && location.pathname.endsWith('/rooms')

  const [providers, setProviders] = useState([])
  const [locations, setLocations] = useState([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState('')
  const [notice, setNotice] = useState('')

  // Filters & Pagination for List View
  const [query, setQuery] = useState('')
  const [filterType, setFilterType] = useState('all')
  const [filterLocation, setFilterLocation] = useState('all')
  const [filterStatus, setFilterStatus] = useState('all')
  const [sort, setSort] = useState('newest')
  const [pageSize, setPageSize] = useState(10)
  const [page, setPage] = useState(1)

  // Dedicated Form Page State (Add / Edit Provider)
  const [editingProvider, setEditingProvider] = useState(null)
  const [providerForm, setProviderForm] = useState(EMPTY_PROVIDER)
  const [savingProvider, setSavingProvider] = useState(false)
  const [loadingForm, setLoadingForm] = useState(false)

  // Dedicated Rooms / Tables Page State
  const [managingProvider, setManagingProvider] = useState(null)
  const [itemForm, setItemForm] = useState(EMPTY_ITEM)
  const [editingItemId, setEditingItemId] = useState(null)
  const [savingItem, setSavingItem] = useState(false)
  const [loadingRooms, setLoadingRooms] = useState(false)

  useEffect(() => {
    getLocations()
      .then((data) => {
        const list = Array.isArray(data) ? data : []
        setLocations(list)
      })
      .catch(() => {})
    loadProviders()
  }, [])

  // Sync dedicated sub-page data when route changes
  useEffect(() => {
    setError('')
    setNotice('')

    if (isNewRoute) {
      setEditingProvider(null)
      setProviderForm({
        ...EMPTY_PROVIDER,
        locationId: locations[0]?.locationId || 1,
      })
      return
    }

    if (isEditRoute && id) {
      setLoadingForm(true)
      getServiceById(id)
        .then((full) => {
          if (!full) throw new Error('Service provider not found.')
          setEditingProvider(full)
          setProviderForm({
            providerName: full.providerName || '',
            serviceType: full.serviceType || 'Hotel',
            locationId: full.locationId || locations[0]?.locationId || 1,
            starRating: full.starRating || 5,
            address: full.address || '',
            phone: full.phone || '',
            website: full.website || '',
            minPrice: full.minPrice ?? 0,
            maxPrice: full.maxPrice ?? 0,
            shortIntro: full.shortIntro || '',
            description: full.detailedDescription || full.description || '',
            amenities: full.amenitiesRaw || (Array.isArray(full.amenities) ? full.amenities.join(', ') : ''),
            checkInOutPolicy: full.checkInOutPolicy || 'Check-in: 14:00 · Check-out: 12:00',
            imageUrl: full.imageUrl || full.thumbnailUrl || '',
            isActive: full.isActive !== false,
          })
        })
        .catch((err) => setError(err.message || 'Could not load provider details.'))
        .finally(() => setLoadingForm(false))
      return
    }

    if (isRoomsRoute && id) {
      setLoadingRooms(true)
      getServiceById(id)
        .then((full) => {
          if (!full) throw new Error('Service provider not found.')
          setManagingProvider(full)
          setItemForm(EMPTY_ITEM)
          setEditingItemId(null)
        })
        .catch((err) => setError(err.message || 'Could not fetch rooms & tables.'))
        .finally(() => setLoadingRooms(false))
    }
  }, [id, isNewRoute, isEditRoute, isRoomsRoute])

  async function loadProviders() {
    setLoading(true)
    setError('')
    try {
      const data = await getServices({ pageSize: 500 })
      setProviders(Array.isArray(data) ? data : [])
    } catch (err) {
      setError(err.message || 'Failed to load service providers.')
    } finally {
      setLoading(false)
    }
  }

  async function handleSaveProvider(e) {
    e.preventDefault()
    setError('')
    if (!providerForm.providerName.trim() || !providerForm.address.trim()) {
      setError('Provider name and address are required.')
      return
    }
    setSavingProvider(true)
    try {
      const payload = {
        ...providerForm,
        locationId: parseInt(providerForm.locationId) || 1,
        starRating: parseInt(providerForm.starRating) || 5,
        minPrice: parseFloat(providerForm.minPrice) || null,
        maxPrice: parseFloat(providerForm.maxPrice) || null,
      }

      if (isEditRoute && id) {
        await updateService(id, payload)
      } else {
        await createService(payload)
      }
      await loadProviders()
      navigate('/admin/providers')
    } catch (err) {
      setError(err.message || 'Error saving provider.')
    } finally {
      setSavingProvider(false)
    }
  }

  async function handleDeleteProvider(p) {
    if (!window.confirm(`Delete "${p.providerName}" (${p.serviceType}) and all of its rooms/tables?`)) return
    setError('')
    try {
      await deleteService(p.providerId)
      await loadProviders()
    } catch (err) {
      setError(err.message || 'Failed to delete provider.')
    }
  }

  async function handleSaveItem(e) {
    e.preventDefault()
    if (!managingProvider) return
    setError('')
    setNotice('')
    if (!itemForm.itemName.trim()) {
      setError('Room / Table name is required.')
      return
    }
    setSavingItem(true)
    try {
      const payload = {
        ...itemForm,
        capacity: parseInt(itemForm.capacity) || 2,
        price: parseFloat(itemForm.price) || 0,
        totalQuantity: parseInt(itemForm.totalQuantity) || 1,
        isActive: itemForm.isAvailable !== false,
      }

      if (editingItemId) {
        await updateServiceItem(managingProvider.providerId, editingItemId, payload)
        setNotice(`Updated "${itemForm.itemName}" successfully.`)
      } else {
        await createServiceItem(managingProvider.providerId, payload)
        setNotice(`Added "${itemForm.itemName}" to ${managingProvider.providerName}.`)
      }

      const updated = await getServiceById(managingProvider.providerId)
      setManagingProvider(updated)
      setItemForm(EMPTY_ITEM)
      setEditingItemId(null)
      loadProviders()
    } catch (err) {
      setError(err.message || 'Error saving room/table item.')
    } finally {
      setSavingItem(false)
    }
  }

  async function handleDeleteItem(it) {
    if (!managingProvider) return
    if (!window.confirm(`Delete room/table "${it.itemName}"?`)) return
    setError('')
    try {
      await deleteServiceItem(managingProvider.providerId, it.itemId)
      const updated = await getServiceById(managingProvider.providerId)
      setManagingProvider(updated)
      if (editingItemId === it.itemId) {
        setEditingItemId(null)
        setItemForm(EMPTY_ITEM)
      }
      loadProviders()
    } catch (err) {
      setError(err.message || 'Failed to delete item.')
    }
  }

  // Computed stats & filtered list
  const counts = useMemo(() => {
    const hotels = providers.filter((p) => p.serviceType === 'Hotel').length
    const resorts = providers.filter((p) => p.serviceType === 'Resort').length
    const restaurants = providers.filter((p) => p.serviceType === 'Restaurant').length
    const totalRooms = providers.reduce((acc, p) => acc + ((p.items || []).length || 0), 0)
    return { total: providers.length, hotels, resorts, restaurants, totalRooms }
  }, [providers])

  const filtered = useMemo(() => {
    const q = query.trim().toLowerCase()
    return providers
      .filter((p) => {
        const matchesQuery =
          !q ||
          `${p.providerName || ''} ${p.address || ''} ${p.locationName || ''} ${p.serviceType || ''}`
            .toLowerCase()
            .includes(q)
        const matchesType = filterType === 'all' || p.serviceType === filterType
        const matchesLoc =
          filterLocation === 'all' || String(p.locationId) === String(filterLocation) || p.locationName === filterLocation
        const matchesStatus =
          filterStatus === 'all' || (filterStatus === 'active') === Boolean(p.isActive !== false)
        return matchesQuery && matchesType && matchesLoc && matchesStatus
      })
      .sort((a, b) => {
        if (sort === 'az') return (a.providerName || '').localeCompare(b.providerName || '')
        if (sort === 'za') return (b.providerName || '').localeCompare(a.providerName || '')
        if (sort === 'priceLow') return Number(a.minPrice || 0) - Number(b.minPrice || 0)
        if (sort === 'priceHigh') return Number(b.minPrice || 0) - Number(a.minPrice || 0)
        if (sort === 'rating') return Number(b.starRating || 0) - Number(a.starRating || 0)
        return Number(b.providerId || 0) - Number(a.providerId || 0)
      })
  }, [providers, query, filterType, filterLocation, filterStatus, sort])

  const pages = Math.max(1, Math.ceil(filtered.length / pageSize))
  const current = Math.min(page, pages)
  const visible = filtered.slice((current - 1) * pageSize, current * pageSize)

  const resetFilters = () => {
    setQuery('')
    setFilterType('all')
    setFilterLocation('all')
    setFilterStatus('all')
    setSort('newest')
    setPage(1)
  }

  // ==========================================================================
  // DEDICATED SUB-PAGE 1: ADD / EDIT SERVICE PROVIDER PAGE
  // ==========================================================================
  if (isNewRoute || isEditRoute) {
    return (
      <main className="at-page at-modern">
        <header className="at-head">
          <div>
            <Link className="at-back" to="/admin/providers">
              <i className="bi bi-arrow-left" /> Back to Stay &amp; Dining
            </Link>
            <h1>{isEditRoute ? `Edit Property: ${editingProvider?.providerName || `#${id}`}` : 'Add New Property'}</h1>
            <p>Configure hotel, luxury resort, or fine-dining restaurant details, pricing range, and policies.</p>
          </div>
          {isEditRoute && id && (
            <Link className="at-secondary" to={`/admin/providers/${id}/rooms`}>
              <i className="bi bi-door-open" /> Manage Rooms / Tables
            </Link>
          )}
        </header>

        {loadingForm ? (
          <div className="at-panel">
            <p className="at-empty">Loading property details...</p>
          </div>
        ) : (
          <form className="at-panel at-form" onSubmit={handleSaveProvider}>
            <h2 className="at-form-title">General Property Information</h2>

            {error && (
              <p className="at-error" role="alert">
                <i className="bi bi-exclamation-triangle-fill" /> {error}
              </p>
            )}

            <div className="at-form-grid">
              <label>
                Property Name *
                <input
                  type="text"
                  required
                  placeholder="e.g. Victoria Nui Sam Lodge or InterContinental Resort"
                  value={providerForm.providerName}
                  onChange={(e) => setProviderForm({ ...providerForm, providerName: e.target.value })}
                />
              </label>

              <label>
                Service Category *
                <select
                  value={providerForm.serviceType}
                  onChange={(e) => setProviderForm({ ...providerForm, serviceType: e.target.value })}
                >
                  <option value="Hotel">Hotel</option>
                  <option value="Resort">Resort</option>
                  <option value="Restaurant">Restaurant</option>
                </select>
              </label>

              <label>
                Destination / Province *
                <select
                  value={providerForm.locationId}
                  onChange={(e) => setProviderForm({ ...providerForm, locationId: e.target.value })}
                >
                  {locations.map((loc) => (
                    <option key={loc.locationId} value={loc.locationId}>
                      {loc.locationName}
                    </option>
                  ))}
                </select>
              </label>

              <label>
                Star Rating (1 – 5 Stars) *
                <select
                  value={providerForm.starRating}
                  onChange={(e) => setProviderForm({ ...providerForm, starRating: Number(e.target.value) })}
                >
                  <option value={5}>5 Stars (★★★★★ Luxury)</option>
                  <option value={4}>4 Stars (★★★★☆ Upscale)</option>
                  <option value={3}>3 Stars (★★★☆☆ Comfort)</option>
                  <option value={2}>2 Stars (★★☆☆☆ Budget)</option>
                  <option value={1}>1 Star (★☆☆☆☆ Basic)</option>
                </select>
              </label>

              <label className="at-wide">
                Full Street Address *
                <input
                  type="text"
                  required
                  placeholder="e.g. Vinh Dong 1, Nui Sam Ward, Chau Doc City, An Giang"
                  value={providerForm.address}
                  onChange={(e) => setProviderForm({ ...providerForm, address: e.target.value })}
                />
              </label>

              <label>
                Contact Phone Number
                <input
                  type="text"
                  placeholder="e.g. +84 296 3865 010"
                  value={providerForm.phone}
                  onChange={(e) => setProviderForm({ ...providerForm, phone: e.target.value })}
                />
              </label>

              <label>
                Official Website
                <input
                  type="url"
                  placeholder="https://..."
                  value={providerForm.website}
                  onChange={(e) => setProviderForm({ ...providerForm, website: e.target.value })}
                />
              </label>

              <label>
                Minimum Price (USD) *
                <input
                  type="number"
                  step="0.01"
                  min="0"
                  required
                  value={providerForm.minPrice}
                  onChange={(e) => setProviderForm({ ...providerForm, minPrice: e.target.value })}
                />
              </label>

              <label>
                Maximum Price (USD) *
                <input
                  type="number"
                  step="0.01"
                  min="0"
                  required
                  value={providerForm.maxPrice}
                  onChange={(e) => setProviderForm({ ...providerForm, maxPrice: e.target.value })}
                />
              </label>

              <label className="at-wide">
                Cover Thumbnail Image URL
                <input
                  type="url"
                  placeholder="https://images.unsplash.com/..."
                  value={providerForm.imageUrl}
                  onChange={(e) => setProviderForm({ ...providerForm, imageUrl: e.target.value })}
                />
              </label>

              {providerForm.imageUrl && (
                <div className="at-wide">
                  <img
                    className="at-preview"
                    src={providerForm.imageUrl}
                    alt="Property cover preview"
                    onError={(e) => {
                      e.currentTarget.style.display = 'none'
                    }}
                  />
                </div>
              )}

              <label className="at-wide">
                Amenities &amp; Facilities (comma-separated)
                <input
                  type="text"
                  placeholder="Free Wi-Fi, Infinity Pool, Buffet Breakfast, Airport Shuttle..."
                  value={providerForm.amenities}
                  onChange={(e) => setProviderForm({ ...providerForm, amenities: e.target.value })}
                />
              </label>

              <label className="at-wide">
                Check-in / Check-out &amp; House Policies
                <input
                  type="text"
                  placeholder="Check-in: 14:00 · Check-out: 12:00"
                  value={providerForm.checkInOutPolicy}
                  onChange={(e) => setProviderForm({ ...providerForm, checkInOutPolicy: e.target.value })}
                />
              </label>

              <label className="at-wide">
                Property Description &amp; Overview
                <textarea
                  rows="4"
                  placeholder="Describe the property location, architectural highlights, and dining/stay experience..."
                  value={providerForm.description}
                  onChange={(e) => setProviderForm({ ...providerForm, description: e.target.value })}
                />
              </label>
            </div>

            <label className="at-check">
              <input
                type="checkbox"
                checked={providerForm.isActive}
                onChange={(e) => setProviderForm({ ...providerForm, isActive: e.target.checked })}
              />
              Publish property (Active &amp; visible on public catalog)
            </label>

            <div className="at-form-actions">
              <Link className="at-secondary" to="/admin/providers">
                Cancel
              </Link>
              <button className="at-primary" type="submit" disabled={savingProvider}>
                <i className="bi bi-check2-circle" />
                {savingProvider ? 'Saving...' : isEditRoute ? 'Save Changes' : 'Create Property'}
              </button>
            </div>
          </form>
        )}
      </main>
    )
  }

  // ==========================================================================
  // DEDICATED SUB-PAGE 2: MANAGE ROOMS / SUITES / DINING TABLES PAGE
  // ==========================================================================
  if (isRoomsRoute) {
    const items = managingProvider?.items || []
    return (
      <main className="at-page at-modern">
        <header className="at-head">
          <div>
            <Link className="at-back" to="/admin/providers">
              <i className="bi bi-arrow-left" /> Back to Stay &amp; Dining
            </Link>
            <h1>
              Rooms &amp; Tables: {managingProvider?.providerName || `Property #${id}`}
            </h1>
            <p>
              Manage room categories, suites, or dining table packages and real-time unit capacities.
            </p>
          </div>
          <div style={{ display: 'flex', gap: '10px', flexWrap: 'wrap' }}>
            <Link className="at-secondary" to={`/admin/providers/${id}/edit`}>
              <i className="bi bi-pencil-square" /> Edit Property Info
            </Link>
          </div>
        </header>

        {loadingRooms ? (
          <div className="at-panel">
            <p className="at-empty">Loading rooms &amp; tables inventory...</p>
          </div>
        ) : (
          <>
            {managingProvider && (
              <section className="at-detail-hero">
                <div className="at-detail-hero-main">
                  {managingProvider.imageUrl ? (
                    <img
                      className="at-hero-image"
                      src={managingProvider.imageUrl}
                      alt={managingProvider.providerName}
                    />
                  ) : (
                    <div className="at-detail-symbol">
                      <i className="bi bi-building" />
                    </div>
                  )}
                  <div>
                    <div className="at-detail-hero-meta">
                      <code>#{managingProvider.providerId}</code>
                      <span className="at-service-badge">{managingProvider.serviceType}</span>
                      <span className="at-status at-active">
                        {'★'.repeat(managingProvider.starRating || 4)} ({managingProvider.starRating}/5)
                      </span>
                    </div>
                    <h2>{managingProvider.providerName}</h2>
                    <p>
                      <i className="bi bi-geo-alt" /> {managingProvider.address || managingProvider.locationName}
                    </p>
                  </div>
                </div>
                <div className="at-detail-price">
                  <small>CONFIGURED UNITS</small>
                  <strong>{items.length}</strong>
                  <span>Room / Table Categories</span>
                </div>
              </section>
            )}

            {/* Dedicated Add / Edit Room or Table Form Panel */}
            <section className="at-panel at-form" style={{ marginBottom: '24px' }}>
              <div className="at-section-head">
                <div>
                  <h2 className="at-form-title" style={{ marginBottom: '4px' }}>
                    {editingItemId ? `Edit Unit #${editingItemId}` : 'Add New Room / Suite / Table'}
                  </h2>
                  <p>Specify unit title, guest capacity, nightly/table rate (USD), and total inventory count.</p>
                </div>
                {editingItemId && (
                  <button
                    type="button"
                    className="at-secondary"
                    onClick={() => {
                      setEditingItemId(null)
                      setItemForm(EMPTY_ITEM)
                    }}
                  >
                    Cancel Edit
                  </button>
                )}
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
                    marginBottom: '16px',
                    fontSize: '13px',
                    fontWeight: 600,
                  }}
                >
                  <i className="bi bi-check-circle-fill" /> {notice}
                </p>
              )}

              <form onSubmit={handleSaveItem}>
                <div className="at-form-grid">
                  <label>
                    Room / Suite / Table Name *
                    <input
                      type="text"
                      required
                      placeholder="e.g. Deluxe Double / Twin Room or VIP Private Dining Table"
                      value={itemForm.itemName}
                      onChange={(e) => setItemForm({ ...itemForm, itemName: e.target.value })}
                    />
                  </label>

                  <label>
                    Unit Rate (USD) *
                    <input
                      type="number"
                      step="0.01"
                      min="1"
                      required
                      value={itemForm.price}
                      onChange={(e) => setItemForm({ ...itemForm, price: e.target.value })}
                    />
                  </label>

                  <label>
                    Max Guest Capacity (Persons) *
                    <input
                      type="number"
                      min="1"
                      max="50"
                      required
                      value={itemForm.capacity}
                      onChange={(e) => setItemForm({ ...itemForm, capacity: e.target.value })}
                    />
                  </label>

                  <label>
                    Total Available Inventory (Units) *
                    <input
                      type="number"
                      min="1"
                      max="500"
                      required
                      value={itemForm.totalQuantity}
                      onChange={(e) => setItemForm({ ...itemForm, totalQuantity: e.target.value })}
                    />
                  </label>

                  <label className="at-wide">
                    Unit Description &amp; Bed / Table Configuration
                    <input
                      type="text"
                      placeholder="e.g. 1 King Bed · 38m² · Private Balcony · Breakfast Included"
                      value={itemForm.description}
                      onChange={(e) => setItemForm({ ...itemForm, description: e.target.value })}
                    />
                  </label>
                </div>

                <label className="at-check">
                  <input
                    type="checkbox"
                    checked={itemForm.isAvailable}
                    onChange={(e) => setItemForm({ ...itemForm, isAvailable: e.target.checked })}
                  />
                  Available for online booking
                </label>

                <div className="at-form-actions">
                  <button type="submit" className="at-primary" disabled={savingItem}>
                    <i className={`bi ${editingItemId ? 'bi-check2-circle' : 'bi-plus-lg'}`} />
                    {savingItem
                      ? 'Saving...'
                      : editingItemId
                      ? 'Update Room / Table'
                      : 'Add Room / Table'}
                  </button>
                </div>
              </form>
            </section>

            {/* Current Rooms / Tables Inventory Table */}
            <section className="at-panel">
              <div className="at-list-heading">
                <div>
                  <h2>Configured Rooms &amp; Dining Tables</h2>
                  <p>Click Edit on any row to load it into the form above.</p>
                </div>
                <span>{items.length} units</span>
              </div>

              {items.length === 0 ? (
                <div className="at-empty">
                  <i className="bi bi-door-closed" />
                  <h3>No rooms or tables configured yet</h3>
                  <p>Use the form above to add the first room or table option for this property.</p>
                </div>
              ) : (
                <div className="at-table-wrap">
                  <table className="at-table">
                    <thead>
                      <tr>
                        <th>ID</th>
                        <th>Room / Table Name</th>
                        <th>Max Capacity</th>
                        <th>Total Units</th>
                        <th>Unit Price</th>
                        <th>Status</th>
                        <th>Actions</th>
                      </tr>
                    </thead>
                    <tbody>
                      {items.map((it) => (
                        <tr key={it.itemId}>
                          <td>
                            <code>#{it.itemId}</code>
                          </td>
                          <td>
                            <strong>{it.itemName}</strong>
                            {it.description && (
                              <div style={{ fontSize: '12px', color: '#72889a', marginTop: '4px' }}>
                                {it.description}
                              </div>
                            )}
                          </td>
                          <td>
                            <span className="at-service-badge">
                              <i className="bi bi-people" style={{ marginRight: '5px' }} />
                              Max {it.capacity} guests
                            </span>
                          </td>
                          <td>
                            <strong>{it.totalQuantity ?? 10}</strong> units
                          </td>
                          <td>
                            <strong className="at-price">{formatPrice(it.basePrice ?? it.price)}</strong>
                          </td>
                          <td>
                            <span className={`at-status at-${it.isAvailable !== false ? 'active' : 'inactive'}`}>
                              {it.isAvailable !== false ? 'Available' : 'Unavailable'}
                            </span>
                          </td>
                          <td>
                            <div className="at-actions">
                              <a
                                href="#edit-room"
                                onClick={(e) => {
                                  e.preventDefault()
                                  setEditingItemId(it.itemId)
                                  setItemForm({
                                    itemName: it.itemName || '',
                                    description: it.description || '',
                                    capacity: it.capacity || 2,
                                    price: it.basePrice ?? it.price ?? 100,
                                    totalQuantity: it.totalQuantity || 10,
                                    imageUrl: it.imageUrl || '',
                                    isAvailable: it.isAvailable !== false,
                                  })
                                  window.scrollTo({ top: 0, behavior: 'smooth' })
                                }}
                              >
                                Edit
                              </a>
                              <button type="button" onClick={() => handleDeleteItem(it)}>
                                Delete
                              </button>
                            </div>
                          </td>
                        </tr>
                      ))}
                    </tbody>
                  </table>
                </div>
              )}
            </section>
          </>
        )}
      </main>
    )
  }

  // ==========================================================================
  // MAIN LIST VIEW: STAY & DINING MANAGEMENT
  // ==========================================================================
  return (
    <main className="at-page at-modern">
      <header className="at-head">
        <div>
          <span className="at-kicker">CONTENT MANAGEMENT / STAY &amp; DINING</span>
          <h1>Stay &amp; Dining Providers</h1>
          <p>Manage Partner Hotels, Luxury Resorts, Fine-Dining Restaurants and their Room / Table inventory.</p>
        </div>
        <Link className="at-primary" to="/admin/providers/new">
          <i className="bi bi-plus-lg" /> Add Property
        </Link>
      </header>

      {/* Stats Cards */}
      <section className="at-stats">
        {[
          ['Total Properties', counts.total, 'bi-buildings'],
          ['Hotels & Resorts', counts.hotels + counts.resorts, 'bi-building-check'],
          ['Restaurants', counts.restaurants, 'bi-cup-hot'],
          ['Rooms & Tables', counts.totalRooms, 'bi-door-open'],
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
            <h2>All Properties</h2>
            <p>Filter by service category, province destination, or star rating.</p>
          </div>
          <span>{filtered.length} properties</span>
        </div>

        <div className="at-filter-grid" style={{ gridTemplateColumns: 'minmax(220px, 1.8fr) repeat(4, minmax(130px, 1fr))' }}>
          <label className="at-search-field">
            <span>Search Property</span>
            <div>
              <i className="bi bi-search" />
              <input
                type="search"
                placeholder="Hotel name, address, province..."
                value={query}
                onChange={(e) => {
                  setQuery(e.target.value)
                  setPage(1)
                }}
              />
            </div>
          </label>

          <label>
            <span>Category</span>
            <select
              value={filterType}
              onChange={(e) => {
                setFilterType(e.target.value)
                setPage(1)
              }}
            >
              <option value="all">All Categories</option>
              <option value="Hotel">Hotels</option>
              <option value="Resort">Resorts</option>
              <option value="Restaurant">Restaurants</option>
            </select>
          </label>

          <label>
            <span>Destination</span>
            <select
              value={filterLocation}
              onChange={(e) => {
                setFilterLocation(e.target.value)
                setPage(1)
              }}
            >
              <option value="all">All Destinations</option>
              {locations.map((loc) => (
                <option key={loc.locationId} value={loc.locationId}>
                  {loc.locationName}
                </option>
              ))}
            </select>
          </label>

          <label>
            <span>Status</span>
            <select
              value={filterStatus}
              onChange={(e) => {
                setFilterStatus(e.target.value)
                setPage(1)
              }}
            >
              <option value="all">All Statuses</option>
              <option value="active">Active</option>
              <option value="inactive">Inactive</option>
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
              <option value="az">Name A–Z</option>
              <option value="za">Name Z–A</option>
              <option value="priceLow">Price Low–High</option>
              <option value="priceHigh">Price High–Low</option>
              <option value="rating">Highest Star Rating</option>
            </select>
          </label>
        </div>

        <div className="at-filter-note">
          <span>
            <i className="bi bi-info-circle" /> Click &quot;Rooms / Tables&quot; or &quot;Edit&quot; on any property to open its dedicated management page.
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

        {loading ? (
          <p className="at-empty">Loading properties...</p>
        ) : visible.length === 0 ? (
          <div className="at-empty">
            <i className="bi bi-building-slash" />
            <h3>No properties match your filters</h3>
            <p>Try clearing the search query or selecting another category.</p>
            <button type="button" className="at-secondary" onClick={resetFilters}>
              Clear filters
            </button>
          </div>
        ) : (
          <div className="at-table-wrap">
            <table className="at-table">
              <thead>
                <tr>
                  <th>Property</th>
                  <th>Category</th>
                  <th>Destination</th>
                  <th>Rating</th>
                  <th>Price Range</th>
                  <th>Units</th>
                  <th>Status</th>
                  <th>Actions</th>
                </tr>
              </thead>
              <tbody>
                {visible.map((p) => (
                  <tr key={p.providerId}>
                    <td>
                      <div className="at-campaign">
                        {p.imageUrl ? (
                          <img src={p.imageUrl} alt={p.providerName} />
                        ) : (
                          <span className="at-campaign-icon">
                            <i className="bi bi-building" />
                          </span>
                        )}
                        <div>
                          <Link to={`/admin/providers/${p.providerId}/edit`}>{p.providerName}</Link>
                          <div style={{ fontSize: '12px', color: '#788b9b' }}>
                            <code>#{p.providerId}</code> · {p.address || p.locationName}
                          </div>
                        </div>
                      </div>
                    </td>
                    <td>
                      <span className="at-service-badge">{p.serviceType}</span>
                    </td>
                    <td>
                      <strong>{p.locationName || 'Vietnam'}</strong>
                    </td>
                    <td>
                      <span style={{ color: '#f59e0b', fontWeight: 700 }}>
                        {'★'.repeat(Math.min(5, Math.max(1, Number(p.starRating) || 4)))}
                      </span>{' '}
                      <small style={{ color: '#698092' }}>({p.starRating}/5)</small>
                    </td>
                    <td>
                      <strong className="at-price">
                        {formatPrice(p.minPrice)} – {formatPrice(p.maxPrice)}
                      </strong>
                    </td>
                    <td>
                      <Link
                        to={`/admin/providers/${p.providerId}/rooms`}
                        style={{
                          display: 'inline-flex',
                          alignItems: 'center',
                          gap: '5px',
                          background: '#eaf7f6',
                          color: '#078b89',
                          padding: '5px 10px',
                          borderRadius: '8px',
                          fontWeight: 700,
                          fontSize: '12px',
                          textDecoration: 'none',
                        }}
                      >
                        <i className="bi bi-door-open" />
                        {(p.items || []).length} units
                      </Link>
                    </td>
                    <td>
                      <span className={`at-status at-${p.isActive !== false ? 'active' : 'inactive'}`}>
                        {p.isActive !== false ? 'Active' : 'Inactive'}
                      </span>
                    </td>
                    <td>
                      <div className="at-actions">
                        <Link to={`/admin/providers/${p.providerId}/rooms`}>Rooms / Tables</Link>
                        <Link to={`/admin/providers/${p.providerId}/edit`}>Edit</Link>
                        <button type="button" onClick={() => handleDeleteProvider(p)}>
                          Delete
                        </button>
                      </div>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        )}

        <footer className="at-footer">
          <span>
            {filtered.length
              ? `Showing ${(current - 1) * pageSize + 1}–${Math.min(current * pageSize, filtered.length)} of ${filtered.length} properties`
              : '0 properties'}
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
