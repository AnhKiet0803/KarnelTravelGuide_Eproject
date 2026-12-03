import { useEffect, useMemo, useState } from 'react'
import { Link, useNavigate, useParams, useLocation } from 'react-router-dom'
import {
  getRoutes,
  getRouteById,
  createRoute,
  updateRoute,
  deleteRoute,
  getVehicles,
  getVehicleById,
  createVehicle,
  updateVehicle,
  deleteVehicle,
  getSchedules,
  getScheduleById,
  createSchedule,
  updateSchedule,
  deleteSchedule,
} from '../../api/transportApi.js'
import { getLocations } from '../../api/servicesApi.js'
import '../../styles/admin/AdminTours.css'

const PAGE_SIZES = [5, 10, 20]
const tomorrowDate = () => new Date(Date.now() + 86400000).toISOString().slice(0, 10)

function formatPrice(num) {
  const n = Number(num) || 0
  if (n < 5000) return new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD' }).format(n)
  return n.toLocaleString('en-US') + ' VND'
}

function normalizeTimeOnly(t) {
  if (!t) return null
  const trimmed = t.trim()
  if (/^\d{2}:\d{2}$/.test(trimmed)) return `${trimmed}:00`
  return trimmed
}

export default function AdminTransportPage() {
  const { id } = useParams()
  const location = useLocation()
  const navigate = useNavigate()

  // Parse sub-page mode from URL path
  const p = location.pathname
  const isRouteForm = p.includes('/admin/transport/routes/')
  const isVehicleForm = p.includes('/admin/transport/vehicles/')
  const isScheduleForm = p.includes('/admin/transport/schedules/')
  const isEditing = Boolean(id) && p.endsWith('/edit')

  const [activeTab, setActiveTab] = useState('routes')
  const [locations, setLocations] = useState([])
  const [routes, setRoutes] = useState([])
  const [vehicles, setVehicles] = useState([])
  const [schedules, setSchedules] = useState([])
  const [loading, setLoading] = useState(true)
  const [loadingForm, setLoadingForm] = useState(false)
  const [saving, setSaving] = useState(false)
  const [error, setError] = useState('')

  // Search & Pagination
  const [query, setQuery] = useState('')
  const [statusFilter, setStatusFilter] = useState('all')
  const [pageSize, setPageSize] = useState(10)
  const [page, setPage] = useState(1)

  // Dedicated Route Form
  const [routeForm, setRouteForm] = useState({
    departureLocationId: 1,
    destinationLocationId: 2,
    distanceKm: 160,
    estimatedDuration: '2h 30m',
    routeDescription: 'Express highway coach route',
  })

  // Dedicated Vehicle Form
  const [vehicleForm, setVehicleForm] = useState({
    vehicleName: '',
    vehicleType: 'Limousine',
    licensePlate: '',
    totalSeats: 16,
    amenities: 'Wi-Fi, Air conditioning, Mineral water, USB charger',
    description: '',
    thumbnailUrl: '',
    isActive: true,
  })

  // Dedicated Schedule Form
  const [scheduleForm, setScheduleForm] = useState({
    routeId: 1,
    vehicleId: 1,
    departureDate: tomorrowDate(),
    departureTime: '08:00',
    arrivalTime: '11:00',
    pickupPoint: 'Central Station',
    dropoffPoint: 'City Center',
    ticketPrice: 25,
    availableSeats: 16,
    status: 'Available',
  })

  useEffect(() => {
    getLocations()
      .then((data) => setLocations(Array.isArray(data) ? data : []))
      .catch(() => {})
    loadAllData()
  }, [])

  // Load sub-page form defaults or existing record when route changes
  useEffect(() => {
    setError('')
    if (isRouteForm) {
      setActiveTab('routes')
      if (isEditing && id) {
        setLoadingForm(true)
        getRouteById(id)
          .then((item) => {
            if (!item) throw new Error('Route not found.')
            setRouteForm({
              departureLocationId: item.departureLocationId || 1,
              destinationLocationId: item.destinationLocationId || 2,
              distanceKm: item.distanceKm ?? 150,
              estimatedDuration: item.estimatedDuration || '2h 30m',
              routeDescription: item.routeDescription || '',
            })
          })
          .catch(() => {
            const match = routes.find((r) => String(r.routeId) === String(id))
            if (match) {
              setRouteForm({
                departureLocationId: match.departureLocationId,
                destinationLocationId: match.destinationLocationId,
                distanceKm: match.distanceKm || 0,
                estimatedDuration: match.estimatedDuration || '',
                routeDescription: match.routeDescription || '',
              })
            } else {
              setError('Could not load route information.')
            }
          })
          .finally(() => setLoadingForm(false))
      } else {
        setRouteForm({
          departureLocationId: locations[0]?.locationId || 1,
          destinationLocationId: locations[1]?.locationId || 2,
          distanceKm: 150,
          estimatedDuration: '2h 30m',
          routeDescription: 'Express highway route',
        })
      }
      return
    }

    if (isVehicleForm) {
      setActiveTab('vehicles')
      if (isEditing && id) {
        setLoadingForm(true)
        getVehicleById(id)
          .then((item) => {
            if (!item) throw new Error('Vehicle not found.')
            setVehicleForm({
              vehicleName: item.vehicleName || '',
              vehicleType: item.vehicleType || 'Limousine',
              licensePlate: item.licensePlate || item.vehicleNumber || '',
              totalSeats: item.totalSeats || 16,
              amenities: item.amenities || '',
              description: item.description || '',
              thumbnailUrl: item.thumbnailUrl || '',
              isActive: item.isActive !== false,
            })
          })
          .catch(() => {
            const match = vehicles.find((v) => String(v.vehicleId) === String(id))
            if (match) {
              setVehicleForm({
                vehicleName: match.vehicleName || '',
                vehicleType: match.vehicleType || 'Limousine',
                licensePlate: match.licensePlate || '',
                totalSeats: match.totalSeats || 16,
                amenities: match.amenities || '',
                description: match.description || '',
                thumbnailUrl: match.thumbnailUrl || '',
                isActive: match.isActive !== false,
              })
            } else {
              setError('Could not load vehicle information.')
            }
          })
          .finally(() => setLoadingForm(false))
      } else {
        setVehicleForm({
          vehicleName: '',
          vehicleType: 'Limousine',
          licensePlate: '',
          totalSeats: 16,
          amenities: 'Wi-Fi, Air conditioning, Mineral water, USB charger',
          description: '',
          thumbnailUrl: '',
          isActive: true,
        })
      }
      return
    }

    if (isScheduleForm) {
      setActiveTab('schedules')
      if (isEditing && id) {
        setLoadingForm(true)
        getScheduleById(id)
          .then((item) => {
            if (!item) throw new Error('Schedule not found.')
            setScheduleForm({
              routeId: item.routeId || routes[0]?.routeId || 1,
              vehicleId: item.vehicleId || vehicles[0]?.vehicleId || 1,
              departureDate: String(item.departureDate || tomorrowDate()).slice(0, 10),
              departureTime: String(item.departureTime || '08:00').slice(0, 5),
              arrivalTime: item.arrivalTime ? String(item.arrivalTime).slice(0, 5) : '11:00',
              pickupPoint: item.pickupPoint || 'Central Station',
              dropoffPoint: item.dropoffPoint || 'City Center',
              ticketPrice: item.ticketPrice ?? 25,
              availableSeats: item.availableSeats ?? 16,
              status: item.status || 'Available',
            })
          })
          .catch(() => {
            const match = schedules.find((s) => String(s.scheduleId) === String(id))
            if (match) {
              setScheduleForm({
                routeId: match.routeId,
                vehicleId: match.vehicleId,
                departureDate: String(match.departureDate || tomorrowDate()).slice(0, 10),
                departureTime: String(match.departureTime || '08:00').slice(0, 5),
                arrivalTime: match.arrivalTime ? String(match.arrivalTime).slice(0, 5) : '11:00',
                pickupPoint: match.pickupPoint || 'Central Station',
                dropoffPoint: match.dropoffPoint || 'City Center',
                ticketPrice: match.ticketPrice ?? 25,
                availableSeats: match.availableSeats ?? 16,
                status: match.status || 'Available',
              })
            } else {
              setError('Could not load schedule information.')
            }
          })
          .finally(() => setLoadingForm(false))
      } else {
        const firstVeh = vehicles[0]
        setScheduleForm({
          routeId: routes[0]?.routeId || 1,
          vehicleId: firstVeh?.vehicleId || 1,
          departureDate: tomorrowDate(),
          departureTime: '08:00',
          arrivalTime: '11:00',
          pickupPoint: 'Central Station',
          dropoffPoint: 'City Center',
          ticketPrice: 25,
          availableSeats: firstVeh?.totalSeats || 16,
          status: 'Available',
        })
      }
    }
  }, [id, isRouteForm, isVehicleForm, isScheduleForm, isEditing])

  async function loadAllData() {
    setLoading(true)
    try {
      const [r, v, s] = await Promise.all([
        getRoutes().catch(() => []),
        getVehicles().catch(() => []),
        getSchedules({ pageSize: 500 }).catch(() => []),
      ])
      setRoutes(Array.isArray(r) ? r : (r?.items || []))
      setVehicles(Array.isArray(v) ? v : (v?.items || []))
      setSchedules(Array.isArray(s) ? s : (s?.items || []))
    } finally {
      setLoading(false)
    }
  }

  async function handleSaveRoute(e) {
    e.preventDefault()
    setError('')
    if (String(routeForm.departureLocationId) === String(routeForm.destinationLocationId)) {
      setError('Departure location and destination location must be different.')
      return
    }
    setSaving(true)
    try {
      const payload = {
        departureLocationId: parseInt(routeForm.departureLocationId),
        destinationLocationId: parseInt(routeForm.destinationLocationId),
        distanceKm: parseFloat(routeForm.distanceKm) || null,
        estimatedDuration: routeForm.estimatedDuration?.trim() || null,
        routeDescription: routeForm.routeDescription?.trim() || null,
      }
      if (isEditing && id) {
        await updateRoute(id, payload)
      } else {
        await createRoute(payload)
      }
      await loadAllData()
      navigate('/admin/transport')
    } catch (err) {
      setError(err.message || 'Error saving transport route.')
    } finally {
      setSaving(false)
    }
  }

  async function handleDeleteRoute(r) {
    if (!window.confirm(`Delete route "${r.departureLocationName} → ${r.destinationLocationName}"?`)) return
    setError('')
    try {
      await deleteRoute(r.routeId)
      await loadAllData()
    } catch (err) {
      setError(err.message || 'Failed to delete route.')
    }
  }

  async function handleSaveVehicle(e) {
    e.preventDefault()
    setError('')
    if (!vehicleForm.vehicleName.trim()) {
      setError('Vehicle name is required.')
      return
    }
    setSaving(true)
    try {
      const payload = {
        vehicleName: vehicleForm.vehicleName.trim(),
        vehicleType: vehicleForm.vehicleType,
        licensePlate: vehicleForm.licensePlate?.trim() || null,
        totalSeats: parseInt(vehicleForm.totalSeats) || 16,
        amenities: vehicleForm.amenities?.trim() || null,
        description: vehicleForm.description?.trim() || null,
        thumbnailUrl: vehicleForm.thumbnailUrl?.trim() || null,
        isActive: Boolean(vehicleForm.isActive),
      }
      if (isEditing && id) {
        await updateVehicle(id, payload)
      } else {
        await createVehicle(payload)
      }
      await loadAllData()
      navigate('/admin/transport')
    } catch (err) {
      setError(err.message || 'Error saving vehicle.')
    } finally {
      setSaving(false)
    }
  }

  async function handleDeleteVehicle(v) {
    if (!window.confirm(`Delete vehicle "${v.vehicleName}" (${v.licensePlate || 'Fleet'})?`)) return
    setError('')
    try {
      await deleteVehicle(v.vehicleId)
      await loadAllData()
    } catch (err) {
      setError(err.message || 'Failed to delete vehicle.')
    }
  }

  async function handleSaveSchedule(e) {
    e.preventDefault()
    setError('')
    setSaving(true)
    try {
      const payload = {
        routeId: parseInt(scheduleForm.routeId),
        vehicleId: parseInt(scheduleForm.vehicleId),
        departureDate: scheduleForm.departureDate,
        departureTime: normalizeTimeOnly(scheduleForm.departureTime) || '08:00:00',
        arrivalTime: normalizeTimeOnly(scheduleForm.arrivalTime),
        pickupPoint: scheduleForm.pickupPoint.trim() || 'Central Station',
        dropoffPoint: scheduleForm.dropoffPoint.trim() || 'City Center',
        ticketPrice: parseFloat(scheduleForm.ticketPrice) || 0,
        availableSeats: parseInt(scheduleForm.availableSeats) || 0,
        status: scheduleForm.status || 'Available',
      }
      if (isEditing && id) {
        await updateSchedule(id, payload)
      } else {
        await createSchedule(payload)
      }
      await loadAllData()
      navigate('/admin/transport')
    } catch (err) {
      setError(err.message || 'Error saving departure schedule.')
    } finally {
      setSaving(false)
    }
  }

  async function handleDeleteSchedule(s) {
    if (!window.confirm(`Delete schedule #${s.scheduleId} (${s.departureLocationName} → ${s.destinationLocationName})?`)) return
    setError('')
    try {
      await deleteSchedule(s.scheduleId)
      await loadAllData()
    } catch (err) {
      setError(err.message || 'Failed to delete schedule.')
    }
  }

  // ==========================================================================
  // DEDICATED SUB-PAGE 1: ROUTE FORM PAGE (/admin/transport/routes/new | :id/edit)
  // ==========================================================================
  if (isRouteForm) {
    return (
      <main className="at-page at-modern">
        <header className="at-head">
          <div>
            <Link className="at-back" to="/admin/transport">
              <i className="bi bi-arrow-left" /> Back to Routes &amp; Vehicles
            </Link>
            <h1>{isEditing ? `Edit Transport Route #${id}` : 'Create Intercity Transport Route'}</h1>
            <p>Configure origin province, destination province, highway distance, and estimated travel duration.</p>
          </div>
        </header>

        {loadingForm ? (
          <div className="at-panel">
            <p className="at-empty">Loading route details...</p>
          </div>
        ) : (
          <form className="at-panel at-form" onSubmit={handleSaveRoute}>
            <h2 className="at-form-title">Route Corridor Details</h2>

            {error && (
              <p className="at-error" role="alert">
                <i className="bi bi-exclamation-triangle-fill" /> {error}
              </p>
            )}

            <div className="at-form-grid">
              <label>
                Departure Province / City *
                <select
                  value={routeForm.departureLocationId}
                  onChange={(e) => setRouteForm({ ...routeForm, departureLocationId: e.target.value })}
                  required
                >
                  {locations.map((loc) => (
                    <option key={loc.locationId} value={loc.locationId}>
                      {loc.locationName}
                    </option>
                  ))}
                </select>
              </label>

              <label>
                Destination Province / City *
                <select
                  value={routeForm.destinationLocationId}
                  onChange={(e) => setRouteForm({ ...routeForm, destinationLocationId: e.target.value })}
                  required
                >
                  {locations.map((loc) => (
                    <option key={loc.locationId} value={loc.locationId}>
                      {loc.locationName}
                    </option>
                  ))}
                </select>
              </label>

              <label>
                Distance (Kilometers) *
                <input
                  type="number"
                  min="1"
                  required
                  placeholder="e.g. 165"
                  value={routeForm.distanceKm}
                  onChange={(e) => setRouteForm({ ...routeForm, distanceKm: e.target.value })}
                />
              </label>

              <label>
                Estimated Travel Duration *
                <input
                  type="text"
                  required
                  placeholder="e.g. 2h 30m or 5h 15m"
                  value={routeForm.estimatedDuration}
                  onChange={(e) => setRouteForm({ ...routeForm, estimatedDuration: e.target.value })}
                />
              </label>

              <label className="at-wide">
                Route Highway &amp; Stopover Notes
                <textarea
                  rows="3"
                  placeholder="e.g. Express highway coach route with 15-minute rest stop..."
                  value={routeForm.routeDescription}
                  onChange={(e) => setRouteForm({ ...routeForm, routeDescription: e.target.value })}
                />
              </label>
            </div>

            <div className="at-form-actions">
              <Link className="at-secondary" to="/admin/transport">
                Cancel
              </Link>
              <button className="at-primary" type="submit" disabled={saving}>
                <i className="bi bi-check2-circle" />
                {saving ? 'Saving...' : isEditing ? 'Save Route Changes' : 'Create Route'}
              </button>
            </div>
          </form>
        )}
      </main>
    )
  }

  // ==========================================================================
  // DEDICATED SUB-PAGE 2: VEHICLE FORM PAGE (/admin/transport/vehicles/new | :id/edit)
  // ==========================================================================
  if (isVehicleForm) {
    return (
      <main className="at-page at-modern">
        <header className="at-head">
          <div>
            <Link className="at-back" to="/admin/transport">
              <i className="bi bi-arrow-left" /> Back to Routes &amp; Vehicles
            </Link>
            <h1>{isEditing ? `Edit Vehicle #${id}` : 'Add New Fleet Vehicle'}</h1>
            <p>Configure vehicle brand, cabin class, license plate, passenger capacity, and onboard amenities.</p>
          </div>
        </header>

        {loadingForm ? (
          <div className="at-panel">
            <p className="at-empty">Loading vehicle configuration...</p>
          </div>
        ) : (
          <form className="at-panel at-form" onSubmit={handleSaveVehicle}>
            <h2 className="at-form-title">Vehicle Specifications</h2>

            {error && (
              <p className="at-error" role="alert">
                <i className="bi bi-exclamation-triangle-fill" /> {error}
              </p>
            )}

            <div className="at-form-grid">
              <label>
                Vehicle / Fleet Name *
                <input
                  type="text"
                  required
                  placeholder="e.g. DCar VIP Limousine 9-Seater"
                  value={vehicleForm.vehicleName}
                  onChange={(e) => setVehicleForm({ ...vehicleForm, vehicleName: e.target.value })}
                />
              </label>

              <label>
                Vehicle Category *
                <select
                  value={vehicleForm.vehicleType}
                  onChange={(e) => setVehicleForm({ ...vehicleForm, vehicleType: e.target.value })}
                >
                  <option value="Limousine">Limousine VIP</option>
                  <option value="SleeperBus">Sleeper Bus / Cabin</option>
                  <option value="TouristCar">Tourist Coach / Car</option>
                </select>
              </label>

              <label>
                License Plate *
                <input
                  type="text"
                  required
                  placeholder="e.g. 29B-888.99"
                  value={vehicleForm.licensePlate}
                  onChange={(e) => setVehicleForm({ ...vehicleForm, licensePlate: e.target.value })}
                />
              </label>

              <label>
                Total Passenger Seats *
                <input
                  type="number"
                  min="1"
                  max="100"
                  required
                  value={vehicleForm.totalSeats}
                  onChange={(e) => setVehicleForm({ ...vehicleForm, totalSeats: e.target.value })}
                />
              </label>

              <label className="at-wide">
                Onboard Amenities (comma-separated)
                <input
                  type="text"
                  placeholder="Wi-Fi, Air conditioning, Massage Leather Seats, USB Charger, Mineral Water..."
                  value={vehicleForm.amenities}
                  onChange={(e) => setVehicleForm({ ...vehicleForm, amenities: e.target.value })}
                />
              </label>

              <label className="at-wide">
                Vehicle Thumbnail Image URL
                <input
                  type="url"
                  placeholder="https://..."
                  value={vehicleForm.thumbnailUrl}
                  onChange={(e) => setVehicleForm({ ...vehicleForm, thumbnailUrl: e.target.value })}
                />
              </label>

              {vehicleForm.thumbnailUrl && (
                <div className="at-wide">
                  <img
                    className="at-preview"
                    src={vehicleForm.thumbnailUrl}
                    alt="Vehicle preview"
                    onError={(e) => {
                      e.currentTarget.style.display = 'none'
                    }}
                  />
                </div>
              )}

              <label className="at-wide">
                Fleet Description &amp; Notes
                <textarea
                  rows="3"
                  placeholder="Describe cabin comfort, luggage allowance, and safety features..."
                  value={vehicleForm.description}
                  onChange={(e) => setVehicleForm({ ...vehicleForm, description: e.target.value })}
                />
              </label>
            </div>

            <label className="at-check">
              <input
                type="checkbox"
                checked={vehicleForm.isActive}
                onChange={(e) => setVehicleForm({ ...vehicleForm, isActive: e.target.checked })}
              />
              Vehicle is active in operational fleet
            </label>

            <div className="at-form-actions">
              <Link className="at-secondary" to="/admin/transport">
                Cancel
              </Link>
              <button className="at-primary" type="submit" disabled={saving}>
                <i className="bi bi-check2-circle" />
                {saving ? 'Saving...' : isEditing ? 'Save Vehicle Changes' : 'Add Vehicle'}
              </button>
            </div>
          </form>
        )}
      </main>
    )
  }

  // ==========================================================================
  // DEDICATED SUB-PAGE 3: SCHEDULE FORM PAGE (/admin/transport/schedules/new | :id/edit)
  // ==========================================================================
  if (isScheduleForm) {
    return (
      <main className="at-page at-modern">
        <header className="at-head">
          <div>
            <Link className="at-back" to="/admin/transport">
              <i className="bi bi-arrow-left" /> Back to Routes &amp; Vehicles
            </Link>
            <h1>{isEditing ? `Edit Departure Schedule #${id}` : 'Add New Departure Schedule'}</h1>
            <p>Assign a vehicle to an intercity route, set departure &amp; arrival times, ticket fare, and seat inventory.</p>
          </div>
        </header>

        {loadingForm ? (
          <div className="at-panel">
            <p className="at-empty">Loading schedule details...</p>
          </div>
        ) : (
          <form className="at-panel at-form" onSubmit={handleSaveSchedule}>
            <h2 className="at-form-title">Schedule &amp; Fare Configuration</h2>

            {error && (
              <p className="at-error" role="alert">
                <i className="bi bi-exclamation-triangle-fill" /> {error}
              </p>
            )}

            <div className="at-form-grid">
              <label>
                Intercity Route *
                <select
                  value={scheduleForm.routeId}
                  onChange={(e) => setScheduleForm({ ...scheduleForm, routeId: e.target.value })}
                  required
                >
                  {routes.map((r) => (
                    <option key={r.routeId} value={r.routeId}>
                      #{r.routeId} · {r.departureLocationName} → {r.destinationLocationName} ({r.distanceKm || 150} km)
                    </option>
                  ))}
                </select>
              </label>

              <label>
                Assigned Fleet Vehicle *
                <select
                  value={scheduleForm.vehicleId}
                  onChange={(e) => {
                    const vid = e.target.value
                    const v = vehicles.find((x) => String(x.vehicleId) === String(vid))
                    setScheduleForm({
                      ...scheduleForm,
                      vehicleId: vid,
                      availableSeats: v?.totalSeats || scheduleForm.availableSeats,
                    })
                  }}
                  required
                >
                  {vehicles.map((v) => (
                    <option key={v.vehicleId} value={v.vehicleId}>
                      {v.vehicleName} ({v.vehicleType} · {v.totalSeats} seats)
                    </option>
                  ))}
                </select>
              </label>

              <label>
                Departure Date *
                <input
                  type="date"
                  required
                  value={scheduleForm.departureDate}
                  onChange={(e) => setScheduleForm({ ...scheduleForm, departureDate: e.target.value })}
                />
              </label>

              <label>
                Ticket Fare (USD) *
                <input
                  type="number"
                  step="0.01"
                  min="1"
                  required
                  value={scheduleForm.ticketPrice}
                  onChange={(e) => setScheduleForm({ ...scheduleForm, ticketPrice: e.target.value })}
                />
              </label>

              <label>
                Departure Time *
                <input
                  type="time"
                  required
                  value={scheduleForm.departureTime}
                  onChange={(e) => setScheduleForm({ ...scheduleForm, departureTime: e.target.value })}
                />
              </label>

              <label>
                Estimated Arrival Time *
                <input
                  type="time"
                  required
                  value={scheduleForm.arrivalTime}
                  onChange={(e) => setScheduleForm({ ...scheduleForm, arrivalTime: e.target.value })}
                />
              </label>

              <label>
                Boarding / Pickup Terminal *
                <input
                  type="text"
                  required
                  placeholder="e.g. Central Bus Terminal / District 1 Lounge"
                  value={scheduleForm.pickupPoint}
                  onChange={(e) => setScheduleForm({ ...scheduleForm, pickupPoint: e.target.value })}
                />
              </label>

              <label>
                Dropoff Terminal *
                <input
                  type="text"
                  required
                  placeholder="e.g. City Center Station"
                  value={scheduleForm.dropoffPoint}
                  onChange={(e) => setScheduleForm({ ...scheduleForm, dropoffPoint: e.target.value })}
                />
              </label>

              <label>
                Available Seats *
                <input
                  type="number"
                  min="0"
                  max="100"
                  required
                  value={scheduleForm.availableSeats}
                  onChange={(e) => setScheduleForm({ ...scheduleForm, availableSeats: e.target.value })}
                />
              </label>

              <label>
                Booking Status *
                <select
                  value={scheduleForm.status}
                  onChange={(e) => setScheduleForm({ ...scheduleForm, status: e.target.value })}
                >
                  <option value="Available">Available (Open for Booking)</option>
                  <option value="Sold Out">Sold Out</option>
                  <option value="Suspended">Suspended</option>
                </select>
              </label>
            </div>

            <div className="at-form-actions">
              <Link className="at-secondary" to="/admin/transport">
                Cancel
              </Link>
              <button className="at-primary" type="submit" disabled={saving}>
                <i className="bi bi-check2-circle" />
                {saving ? 'Saving...' : isEditing ? 'Save Schedule Changes' : 'Create Schedule'}
              </button>
            </div>
          </form>
        )}
      </main>
    )
  }

  // ==========================================================================
  // MAIN LIST VIEW: ROUTES, VEHICLES & SCHEDULES
  // ==========================================================================
  const filteredRoutes = routes.filter((r) => {
    const q = query.trim().toLowerCase()
    if (!q) return true
    return `${r.routeId} ${r.departureLocationName || ''} ${r.destinationLocationName || ''} ${r.routeDescription || ''}`
      .toLowerCase()
      .includes(q)
  })

  const filteredVehicles = vehicles.filter((v) => {
    const q = query.trim().toLowerCase()
    const matchesQ =
      !q ||
      `${v.vehicleId} ${v.vehicleName || ''} ${v.licensePlate || ''} ${v.vehicleType || ''}`
        .toLowerCase()
        .includes(q)
    const matchesStatus =
      statusFilter === 'all' || (statusFilter === 'active') === Boolean(v.isActive !== false)
    return matchesQ && matchesStatus
  })

  const filteredSchedules = schedules.filter((s) => {
    const q = query.trim().toLowerCase()
    const isAvail = s.status !== 'Hết chỗ' && s.status !== 'Sold Out' && (s.availableSeats ?? 1) > 0
    const matchesQ =
      !q ||
      `${s.scheduleId} ${s.departureLocationName || ''} ${s.destinationLocationName || ''} ${s.vehicleName || ''} ${s.departureDate || ''}`
        .toLowerCase()
        .includes(q)
    const matchesStatus =
      statusFilter === 'all' || (statusFilter === 'active' ? isAvail : !isAvail)
    return matchesQ && matchesStatus
  })

  const activeList =
    activeTab === 'routes'
      ? filteredRoutes
      : activeTab === 'vehicles'
      ? filteredVehicles
      : filteredSchedules

  const pages = Math.max(1, Math.ceil(activeList.length / pageSize))
  const current = Math.min(page, pages)
  const visible = activeList.slice((current - 1) * pageSize, current * pageSize)

  const addNewPath =
    activeTab === 'routes'
      ? '/admin/transport/routes/new'
      : activeTab === 'vehicles'
      ? '/admin/transport/vehicles/new'
      : '/admin/transport/schedules/new'

  const addNewLabel =
    activeTab === 'routes'
      ? 'Add Route'
      : activeTab === 'vehicles'
      ? 'Add Vehicle'
      : 'Add Schedule'

  return (
    <main className="at-page at-modern">
      <header className="at-head">
        <div>
          <span className="at-kicker">CONTENT MANAGEMENT / TRANSPORTATION</span>
          <h1>Routes, Vehicles &amp; Schedules</h1>
          <p>Manage intercity transport corridors, passenger fleet vehicles, and daily departure timetables.</p>
        </div>
        <Link className="at-primary" to={addNewPath}>
          <i className="bi bi-plus-lg" /> {addNewLabel}
        </Link>
      </header>

      {/* Stats Overview */}
      <section className="at-stats">
        {[
          ['Intercity Routes', routes.length, 'bi-signpost-split'],
          ['Fleet Vehicles', vehicles.length, 'bi-bus-front'],
          ['Total Schedules', schedules.length, 'bi-calendar2-week'],
          [
            'Open Departures',
            schedules.filter((s) => (s.availableSeats ?? 0) > 0 && s.status !== 'Sold Out' && s.status !== 'Hết chỗ').length,
            'bi-check-circle',
          ],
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
        {/* Section Tabs Header */}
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
            {[
              { id: 'routes', label: `Intercity Routes (${routes.length})`, icon: 'bi-signpost-split' },
              { id: 'vehicles', label: `Vehicles Fleet (${vehicles.length})`, icon: 'bi-bus-front' },
              { id: 'schedules', label: `Departure Schedules (${schedules.length})`, icon: 'bi-clock-history' },
            ].map((t) => {
              const isSelected = activeTab === t.id
              return (
                <button
                  key={t.id}
                  type="button"
                  onClick={() => {
                    setActiveTab(t.id)
                    setPage(1)
                  }}
                  style={{
                    border: 'none',
                    borderBottom: isSelected ? '3px solid #079b98' : '3px solid transparent',
                    background: isSelected ? '#eaf7f6' : 'transparent',
                    color: isSelected ? '#078b89' : '#526d80',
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
                  <i className={`bi ${t.icon}`} />
                  {t.label}
                </button>
              )
            })}
          </div>

          <div style={{ paddingBottom: '10px', display: 'flex', gap: '8px' }}>
            <Link className="at-secondary" to="/admin/transport/routes/new">
              + Route
            </Link>
            <Link className="at-secondary" to="/admin/transport/vehicles/new">
              + Vehicle
            </Link>
            <Link className="at-secondary" to="/admin/transport/schedules/new">
              + Schedule
            </Link>
          </div>
        </div>

        {/* Filter Bar */}
        <div
          className="at-filter-grid"
          style={{ gridTemplateColumns: 'minmax(240px, 2fr) minmax(160px, 1fr) auto', alignItems: 'end', paddingBottom: '18px' }}
        >
          <label className="at-search-field">
            <span>Search {activeTab}</span>
            <div>
              <i className="bi bi-search" />
              <input
                type="search"
                placeholder={
                  activeTab === 'routes'
                    ? 'Search origin or destination city...'
                    : activeTab === 'vehicles'
                    ? 'Search vehicle name, type or license plate...'
                    : 'Search route, vehicle, or departure date...'
                }
                value={query}
                onChange={(e) => {
                  setQuery(e.target.value)
                  setPage(1)
                }}
              />
            </div>
          </label>

          {activeTab !== 'routes' && (
            <label>
              <span>Status Filter</span>
              <select
                value={statusFilter}
                onChange={(e) => {
                  setStatusFilter(e.target.value)
                  setPage(1)
                }}
              >
                <option value="all">All Statuses</option>
                <option value="active">Active / Available</option>
                <option value="inactive">Inactive / Sold Out</option>
              </select>
            </label>
          )}

          <div>
            <button
              type="button"
              className="at-secondary"
              onClick={() => {
                setQuery('')
                setStatusFilter('all')
                setPage(1)
              }}
            >
              <i className="bi bi-arrow-counterclockwise" /> Reset
            </button>
          </div>
        </div>

        {error && (
          <p className="at-error" role="alert">
            {error}
          </p>
        )}

        {loading ? (
          <p className="at-empty">Loading transportation data...</p>
        ) : visible.length === 0 ? (
          <div className="at-empty">
            <i className="bi bi-bus-front" />
            <h3>No {activeTab} found</h3>
            <p>Try clearing the search box or create a new entry.</p>
          </div>
        ) : (
          <div className="at-table-wrap">
            {/* TAB 1: ROUTES TABLE */}
            {activeTab === 'routes' && (
              <table className="at-table">
                <thead>
                  <tr>
                    <th>Route ID</th>
                    <th>Origin City</th>
                    <th>Destination City</th>
                    <th>Distance</th>
                    <th>Est. Duration</th>
                    <th>Corridor Notes</th>
                    <th>Actions</th>
                  </tr>
                </thead>
                <tbody>
                  {visible.map((r) => (
                    <tr key={r.routeId}>
                      <td>
                        <code>#{r.routeId}</code>
                      </td>
                      <td>
                        <strong>{r.departureLocationName}</strong>
                      </td>
                      <td>
                        <strong>{r.destinationLocationName}</strong>
                      </td>
                      <td>
                        <span className="at-service-badge">{r.distanceKm ? `${r.distanceKm} km` : '150 km'}</span>
                      </td>
                      <td>{r.estimatedDuration || '2h 30m'}</td>
                      <td style={{ color: '#6c8394', maxWidth: '280px' }}>
                        {r.routeDescription || 'Express highway corridor'}
                      </td>
                      <td>
                        <div className="at-actions">
                          <Link to={`/admin/transport/routes/${r.routeId}/edit`}>Edit</Link>
                          <button type="button" onClick={() => handleDeleteRoute(r)}>
                            Delete
                          </button>
                        </div>
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            )}

            {/* TAB 2: VEHICLES TABLE */}
            {activeTab === 'vehicles' && (
              <table className="at-table">
                <thead>
                  <tr>
                    <th>Vehicle</th>
                    <th>Category</th>
                    <th>License Plate</th>
                    <th>Capacity</th>
                    <th>Amenities</th>
                    <th>Status</th>
                    <th>Actions</th>
                  </tr>
                </thead>
                <tbody>
                  {visible.map((v) => (
                    <tr key={v.vehicleId}>
                      <td>
                        <div className="at-campaign">
                          {v.thumbnailUrl ? (
                            <img src={v.thumbnailUrl} alt={v.vehicleName} />
                          ) : (
                            <span className="at-campaign-icon">
                              <i className="bi bi-bus-front" />
                            </span>
                          )}
                          <div>
                            <Link to={`/admin/transport/vehicles/${v.vehicleId}/edit`}>{v.vehicleName}</Link>
                            <code>#{v.vehicleId}</code>
                          </div>
                        </div>
                      </td>
                      <td>
                        <span className="at-service-badge">{v.vehicleType}</span>
                      </td>
                      <td>
                        <code>{v.licensePlate || '29B-888.99'}</code>
                      </td>
                      <td>
                        <strong>{v.totalSeats}</strong> seats
                      </td>
                      <td style={{ fontSize: '12px', color: '#6c8394', maxWidth: '240px' }}>
                        {v.amenities || 'Wi-Fi, AC, Reclining Seats'}
                      </td>
                      <td>
                        <span className={`at-status at-${v.isActive !== false ? 'active' : 'inactive'}`}>
                          {v.isActive !== false ? 'Active' : 'Inactive'}
                        </span>
                      </td>
                      <td>
                        <div className="at-actions">
                          <Link to={`/admin/transport/vehicles/${v.vehicleId}/edit`}>Edit</Link>
                          <button type="button" onClick={() => handleDeleteVehicle(v)}>
                            Delete
                          </button>
                        </div>
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            )}

            {/* TAB 3: SCHEDULES TABLE */}
            {activeTab === 'schedules' && (
              <table className="at-table">
                <thead>
                  <tr>
                    <th>ID</th>
                    <th>Route Corridor</th>
                    <th>Vehicle</th>
                    <th>Departure Date &amp; Time</th>
                    <th>Pickup &amp; Dropoff</th>
                    <th>Ticket Fare</th>
                    <th>Seats Left</th>
                    <th>Status</th>
                    <th>Actions</th>
                  </tr>
                </thead>
                <tbody>
                  {visible.map((s) => {
                    const isAvail =
                      s.status !== 'Hết chỗ' && s.status !== 'Sold Out' && (s.availableSeats ?? 0) > 0
                    return (
                      <tr key={s.scheduleId}>
                        <td>
                          <code>#{s.scheduleId}</code>
                        </td>
                        <td>
                          <strong>
                            {s.departureLocationName} → {s.destinationLocationName}
                          </strong>
                        </td>
                        <td>
                          <div>
                            <strong>{s.vehicleName}</strong>
                          </div>
                          <span className="at-service-badge" style={{ marginTop: '4px' }}>
                            {s.vehicleType || 'Limousine'}
                          </span>
                        </td>
                        <td>
                          <strong>{String(s.departureDate || '').slice(0, 10)}</strong>
                          <div style={{ fontSize: '12px', color: '#078b89', fontWeight: 700, marginTop: '3px' }}>
                            <i className="bi bi-clock" /> {String(s.departureTime || '').slice(0, 5)}
                            {s.arrivalTime ? ` → ${String(s.arrivalTime).slice(0, 5)}` : ''}
                          </div>
                        </td>
                        <td style={{ fontSize: '12px', color: '#526d80' }}>
                          <div>
                            <i className="bi bi-geo-alt" style={{ color: '#079b98' }} /> {s.pickupPoint}
                          </div>
                          <div>
                            <i className="bi bi-flag" style={{ color: '#168454' }} /> {s.dropoffPoint}
                          </div>
                        </td>
                        <td>
                          <strong className="at-price">{formatPrice(s.ticketPrice)}</strong>
                        </td>
                        <td>
                          <strong>{s.availableSeats}</strong> seats
                        </td>
                        <td>
                          <span className={`at-status at-${isAvail ? 'active' : 'inactive'}`}>
                            {isAvail ? 'Available' : 'Sold Out'}
                          </span>
                        </td>
                        <td>
                          <div className="at-actions">
                            <Link to={`/admin/transport/schedules/${s.scheduleId}/edit`}>Edit</Link>
                            <button type="button" onClick={() => handleDeleteSchedule(s)}>
                              Delete
                            </button>
                          </div>
                        </td>
                      </tr>
                    )
                  })}
                </tbody>
              </table>
            )}
          </div>
        )}

        <footer className="at-footer">
          <span>
            {activeList.length
              ? `Showing ${(current - 1) * pageSize + 1}–${Math.min(current * pageSize, activeList.length)} of ${activeList.length} ${activeTab}`
              : `0 ${activeTab}`}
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
