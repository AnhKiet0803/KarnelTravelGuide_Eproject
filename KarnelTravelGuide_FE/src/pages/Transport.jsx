import React, { useEffect, useMemo, useState } from 'react';
import { useNavigate, useSearchParams } from 'react-router-dom';
import { getTransportSchedules, getRoutes } from '../api/transportApi.js';
import { isScheduleInPast } from '../utils/dateFilters.js';
import '../styles/transport/Transport.css';

const today = () => {
    const d = new Date();
    return new Date(d.getTime() - d.getTimezoneOffset() * 60000).toISOString().slice(0, 10);
};
const money = (n) => {
    const val = Number(n) || 0;
    if (val < 5000) return new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD' }).format(val);
    return new Intl.NumberFormat('en-US').format(val) + ' VND';
};
const minutes = (t) => {
    const [h, m] = String(t || '08:00').split(':').map(Number);
    return (h || 0) * 60 + (m || 0);
};
const clock = (t, duration) => {
    const x = (minutes(t) + duration) % 1440;
    return `${String(Math.floor(x / 60)).padStart(2, '0')}:${String(x % 60).padStart(2, '0')}`;
};
const durationText = (n) => `${Math.floor(n / 60)}h ${String(n % 60).padStart(2, '0')}m`;

const VEHICLE_TABS = [
    { id: 'all', name: 'All Road Vehicles', icon: '🚌' },
    { id: 'Limousine', name: 'Limousine', icon: '🚐' },
    { id: 'SleeperBus', name: 'Sleeper Bus', icon: '🛏️' },
    { id: 'TouristCar', name: 'Tourist Car', icon: '🚍' }
];

const WINDOWS = [
    { id: 'all', name: 'All day', start: 0, end: 1440 },
    { id: 'early', name: '00:00 – 06:00', start: 0, end: 360 },
    { id: 'morning', name: '06:00 – 12:00', start: 360, end: 720 },
    { id: 'afternoon', name: '12:00 – 18:00', start: 720, end: 1080 },
    { id: 'evening', name: '18:00 – 24:00', start: 1080, end: 1440 }
];

const IMG = {
    bus: 'https://images.unsplash.com/photo-1570125909232-eb263c188f7e?auto=format&fit=crop&w=700&q=85',
    limousine: 'https://images.unsplash.com/photo-1544620347-c4fd4a3d5957?auto=format&fit=crop&w=700&q=85',
    sleeper: 'https://images.unsplash.com/photo-1544620347-c4fd4a3d5957?auto=format&fit=crop&w=700&q=85',
    interior: 'https://images.unsplash.com/photo-1507035895480-2b3156c31fc8?auto=format&fit=crop&w=700&q=85',
};

const DATA = [
    { id: 1, from: 'Hà Nội', to: 'Quảng Ninh', name: 'Karnel Express', sub: 'TouristCar · 45 seats', variant: 'TouristCar', depart: '07:00', departureDate: today(), duration: 150, price: 25, seats: 18, rating: 4.8, operator: 'Karnel Express', pickup: 'Hanoi Central Station', dropoff: 'Ha Long City Center', amenities: ['Wi-Fi', 'Air conditioning', 'USB charging'], image: IMG.bus, featured: true },
    { id: 2, from: 'Đà Nẵng', to: 'Quảng Nam', name: 'Premium Limousine', sub: 'Limousine · 16 seats', variant: 'Limousine', depart: '09:30', departureDate: today(), duration: 60, price: 18, seats: 9, rating: 4.9, operator: 'Premium Limousine', pickup: 'Da Nang Center', dropoff: 'Hoi An Ancient Town', amenities: ['Wi-Fi', 'Reclining seats', 'USB charging'], image: IMG.limousine },
];

const SORT_OPTIONS = [
    'Recommended',
    'Lowest price',
    'Highest price',
    'Earliest departure',
    'Latest departure',
    'Shortest duration',
    'Top rated'
];

const detailTabs = ['Pick-up / Drop-off', 'Amenities', 'Policy', 'Photos', 'Reviews'];
const DEFAULT_PASSENGERS = { adults: 1, children: 0, infants: 0 };

function FilterCheck({ label, checked, onChange }) {
    return (
        <label className="ktr-check">
            <input type="checkbox" checked={checked} onChange={(e) => onChange(e.target.checked)} />
            <span>{label}</span>
        </label>
    );
}

function Details({ trip, tab, setTab, onClose }) {
    return (
        <div className="ktr-details">
            <div className="ktr-detail-tabs" role="tablist" aria-label="Trip details">
                {detailTabs.map((t) => (
                    <button role="tab" aria-selected={tab === t} className={tab === t ? 'active' : ''} key={t} onClick={() => setTab(t)}>
                        {t}
                    </button>
                ))}
                <button className="ktr-close" aria-label="Close details" onClick={onClose}>×</button>
            </div>
            <div className="ktr-detail-body">
                {tab === 'Pick-up / Drop-off' && (
                    <div className="ktr-stops">
                        <div>
                            <b>{trip.depart} · {trip.pickup}</b>
                            <small>Departure point ({trip.from}) · Date: {trip.departureDate || today()}</small>
                        </div>
                        <div>
                            <b>{clock(trip.depart, trip.duration)} · {trip.dropoff}</b>
                            <small>Arrival point ({trip.to}){minutes(trip.depart) + trip.duration >= 1440 ? ' · Next day' : ''}</small>
                        </div>
                    </div>
                )}
                {tab === 'Reviews' && (
                    <div className="ktr-info">
                        <h4>★ {trip.rating.toFixed(1)} / 5</h4>
                        <p>Verified Karnel Travels partner fleet with professional drivers and punctual departures.</p>
                    </div>
                )}
                {tab === 'Policy' && (
                    <div className="ktr-info">
                        <h4>Booking and cancellation terms</h4>
                        <p>Your seat is automatically held for 5 minutes upon reservation while you complete PayPal checkout. Free cancellation before hold expiration.</p>
                    </div>
                )}
                {tab === 'Photos' && (
                    <div className="ktr-photos">
                        <img src={trip.image} alt={`${trip.name}`} />
                        <img src={IMG.interior} alt="Interior view" />
                    </div>
                )}
                {tab === 'Amenities' && (
                    <div className="ktr-amenities">
                        {trip.amenities.map((a) => <span key={a}>✓ {a}</span>)}
                    </div>
                )}
            </div>
        </div>
    );
}

function BusTripCard({ trip, expanded, onToggle, tab, setTab, onBook, requiredSeats }) {
    const nextDay = minutes(trip.depart) + trip.duration >= 1440;
    return (
        <article className={`ktr-trip ktr-bus-card ktr-no-promo ${expanded ? 'expanded' : ''}`}>
            <div className="ktr-bus-layout">
                <div className="ktr-bus-photo">
                    <img src={trip.image} alt={trip.name} loading="lazy" />
                </div>
                <div className="ktr-bus-main">
                    <div className="ktr-bus-heading">
                        <h3>{trip.name}</h3>
                        <span className="ktr-bus-rating">★ {trip.rating.toFixed(1)}</span>
                    </div>
                    <p className="ktr-bus-type">
                        {trip.from} → {trip.to} · {trip.sub}
                        {trip.departureDate && <span className="ms-2 badge bg-light text-dark border">📅 {trip.departureDate}</span>}
                    </p>
                    <div className="ktr-bus-stops">
                        <div>
                            <span className="ktr-stop-icon">◉</span>
                            <strong>{trip.depart}</strong>
                            <span className="ktr-stop-label"> · {trip.pickup}</span>
                        </div>
                        <div className="ktr-bus-duration">{durationText(trip.duration)}</div>
                        <div>
                            <span className="ktr-stop-icon">♦</span>
                            <strong>{clock(trip.depart, trip.duration)}</strong>
                            <span className="ktr-stop-label"> · {trip.dropoff}</span>
                            {nextDay && <small> (+1 day)</small>}
                        </div>
                    </div>
                </div>
                <div className="ktr-bus-right">
                    <strong className="ktr-bus-price">{money(trip.price)}</strong>
                    <span className="ktr-bus-seats">
                        {trip.seats > 0 ? `${trip.seats} seats available` : 'Sold out'}
                    </span>
                    <div className="ktr-bus-actions">
                        <button type="button" className="ktr-bus-detail-button" aria-expanded={expanded} onClick={onToggle}>
                            {expanded ? 'Hide details ▴' : 'View details ▾'}
                        </button>
                        <button
                            type="button"
                            className="ktr-bus-book-button"
                            disabled={trip.seats < requiredSeats}
                            onClick={() => onBook(trip)}
                        >
                            {trip.seats >= requiredSeats ? 'Book Ticket' : 'Sold Out'}
                        </button>
                    </div>
                </div>
            </div>
            <div className="ktr-bus-bottom">
                <span>✓ INSTANT CONFIRMATION · {trip.variant.toUpperCase()}</span>
            </div>
            {expanded && <Details trip={trip} tab={tab} setTab={setTab} onClose={onToggle} />}
        </article>
    );
}

export default function Transport() {
    const navigate = useNavigate();
    const [searchParams] = useSearchParams();

    const initialFrom = searchParams.get('search') || searchParams.get('from') || '';
    const initialTo = searchParams.get('destination') || searchParams.get('to') || '';
    const initialDate = searchParams.get('date') || '';
    const initialScheduleId = searchParams.get('scheduleId') || '';

    const [activeVehicleTab, setActiveVehicleTab] = useState('all');
    const [draft, setDraft] = useState({
        from: initialFrom,
        to: initialTo,
        date: initialDate,
        time: 'all',
        passengers: { ...DEFAULT_PASSENGERS }
    });
    const [search, setSearch] = useState({ ...draft });
    const [sort, setSort] = useState('Recommended');
    const [variants, setVariants] = useState([]);
    const [operators, setOperators] = useState([]);
    const [onlyAvailable, setOnlyAvailable] = useState(false);
    const [sidebarTime, setSidebarTime] = useState('all');
    const [expanded, setExpanded] = useState(initialScheduleId ? Number(initialScheduleId) : null);
    const [tab, setTab] = useState('Pick-up / Drop-off');
    const [page, setPage] = useState(1);
    const [showFilters, setShowFilters] = useState(false);
    const [notice, setNotice] = useState('');
    const [loading, setLoading] = useState(true);

    const [remoteSchedules, setRemoteSchedules] = useState([]);
    const [routesList, setRoutesList] = useState([]);

    useEffect(() => {
        let alive = true;
        async function loadData() {
            setLoading(true);
            try {
                const [schedData, routesData] = await Promise.all([
                    getTransportSchedules({ pageSize: 1000 }),
                    getRoutes().catch(() => [])
                ]);
                const items = Array.isArray(schedData) ? schedData : (schedData?.items || []);
                if (alive && Array.isArray(routesData)) {
                    setRoutesList(routesData);
                }
                if (alive && items.length > 0) {
                    const mapped = items.map((s) => {
                        const rawType = s.vehicleType || s.VehicleType || 'TouristCar';
                        const typeLower = rawType.toLowerCase();
                        const depart = String(s.departureTime || s.DepartureTime || '08:00').slice(0, 5);
                        const arrival = s.arrivalTime || s.ArrivalTime;
                        let duration = 150;
                        if (arrival) {
                            const diff = minutes(String(arrival).slice(0, 5)) - minutes(depart);
                            duration = diff > 0 ? diff : diff + 1440;
                        }
                        const img = typeLower.includes('limousine')
                            ? IMG.limousine
                            : typeLower.includes('sleeper')
                            ? IMG.sleeper
                            : IMG.bus;
                        const depDate = String(s.departureDate || s.DepartureDate || today()).slice(0, 10);

                        return {
                            id: s.scheduleId || s.ScheduleId,
                            routeId: s.routeId || s.RouteId,
                            from: s.departureLocationName || s.DepartureLocationName || 'Departure',
                            to: s.destinationLocationName || s.DestinationLocationName || 'Destination',
                            name: s.vehicleName || s.VehicleName || 'Karnel Express',
                            sub: `${rawType} · ${s.availableSeats ?? s.AvailableSeats ?? 0} seats left`,
                            variant: rawType,
                            depart,
                            departureDate: depDate,
                            duration,
                            price: Number(s.ticketPrice ?? s.TicketPrice ?? 0),
                            seats: Number(s.availableSeats ?? s.AvailableSeats ?? 0),
                            status: s.status || s.Status || 'Mở bán',
                            rating: 4.8,
                            operator: s.vehicleName || s.VehicleName || 'Karnel Express',
                            pickup: s.pickupPoint || s.PickupPoint || 'Central Station',
                            dropoff: s.dropoffPoint || s.DropoffPoint || 'City Center',
                            amenities: ['High-Speed Wi-Fi', 'Air Conditioning', 'Mineral Water', 'Reclining Seats'],
                            image: img,
                            featured: false,
                        };
                    }).filter((trip) => !isScheduleInPast(trip.departureDate, trip.depart));
                    setRemoteSchedules(mapped);
                }
            } catch (err) {
                console.warn('Could not fetch transport schedules from backend:', err.message);
            } finally {
                if (alive) setLoading(false);
            }
        }
        loadData();
        return () => { alive = false; };
    }, []);

    const allTrips = useMemo(() => {
        return remoteSchedules.length > 0 ? remoteSchedules : DATA;
    }, [remoteSchedules]);

    const fromLocations = useMemo(() => {
        const names = new Set([
            ...allTrips.map((t) => t.from),
            ...routesList.map((r) => r.departureLocationName || r.DepartureLocationName)
        ].filter(Boolean));
        return [...names].sort((a, b) => a.localeCompare(b));
    }, [allTrips, routesList]);

    const toLocations = useMemo(() => {
        const names = new Set([
            ...allTrips.map((t) => t.to),
            ...routesList.map((r) => r.destinationLocationName || r.DestinationLocationName)
        ].filter(Boolean));
        return [...names].sort((a, b) => a.localeCompare(b));
    }, [allTrips, routesList]);

    const allVariants = useMemo(() => [...new Set(allTrips.map((t) => t.variant).filter(Boolean))], [allTrips]);
    const allOperators = useMemo(() => [...new Set(allTrips.map((t) => t.operator).filter(Boolean))], [allTrips]);

    const reset = () => {
        const emptySearch = { from: '', to: '', date: '', time: 'all', passengers: { ...DEFAULT_PASSENGERS } };
        setActiveVehicleTab('all');
        setDraft(emptySearch);
        setSearch(emptySearch);
        setVariants([]);
        setOperators([]);
        setOnlyAvailable(false);
        setSidebarTime('all');
        setSort('Recommended');
        setPage(1);
    };

    const toggle = (item, value, set) =>
        set((prev) => (value ? [...prev, item] : prev.filter((x) => x !== item)));

    const filtered = useMemo(() => {
        const inWindow = (time, id) => {
            const w = WINDOWS.find((x) => x.id === id) || WINDOWS[0];
            return minutes(time) >= w.start && minutes(time) < w.end;
        };
        const qFrom = (search.from || '').trim().toLowerCase();
        const qTo = (search.to || '').trim().toLowerCase();
        const qDate = (search.date || '').trim();

        const result = allTrips.filter((t) => {
            if (isScheduleInPast(t.departureDate, t.depart)) return false;
            if (initialScheduleId && String(t.id) === String(initialScheduleId)) return true;
            const matchTab = activeVehicleTab === 'all' || t.variant === activeVehicleTab;
            const matchFrom = !qFrom || t.from.toLowerCase().includes(qFrom);
            const matchTo = !qTo || t.to.toLowerCase().includes(qTo);
            const matchDate = !qDate || !t.departureDate || t.departureDate === qDate;
            const matchTime = inWindow(t.depart, search.time) && inWindow(t.depart, sidebarTime);
            const matchVariant = !variants.length || variants.includes(t.variant);
            const matchOperator = !operators.length || operators.includes(t.operator);
            const matchSeats = !onlyAvailable || t.seats > 0;
            return matchTab && matchFrom && matchTo && matchDate && matchTime && matchVariant && matchOperator && matchSeats;
        });

        return [...result].sort((a, b) =>
            sort === 'Lowest price'
                ? a.price - b.price
                : sort === 'Highest price'
                ? b.price - a.price
                : sort === 'Earliest departure'
                ? (String(a.departureDate || '').localeCompare(String(b.departureDate || '')) || minutes(a.depart) - minutes(b.depart))
                : sort === 'Latest departure'
                ? (String(b.departureDate || '').localeCompare(String(a.departureDate || '')) || minutes(b.depart) - minutes(a.depart))
                : sort === 'Shortest duration'
                ? a.duration - b.duration
                : a.id - b.id
        );
    }, [allTrips, activeVehicleTab, search, sidebarTime, variants, operators, onlyAvailable, sort, initialScheduleId]);

    const PAGE_SIZE = 10;
    const pages = Math.max(1, Math.ceil(filtered.length / PAGE_SIZE));
    const currentPage = Math.min(page, pages);
    const visible = filtered.slice((currentPage - 1) * PAGE_SIZE, currentPage * PAGE_SIZE);

    const paginationRange = useMemo(() => {
        if (pages <= 7) return Array.from({ length: pages }, (_, i) => i + 1);
        const items = [1];
        if (currentPage > 3) items.push('...');
        const start = Math.max(2, currentPage - 1);
        const end = Math.min(pages - 1, currentPage + 1);
        for (let i = start; i <= end; i++) items.push(i);
        if (currentPage < pages - 2) items.push('...');
        items.push(pages);
        return items;
    }, [pages, currentPage]);

    const updateDraft = (key, value) => setDraft((s) => ({ ...s, [key]: value }));

    const submit = (e) => {
        e.preventDefault();
        if (draft.from && draft.to && draft.from.trim().toLowerCase() === draft.to.trim().toLowerCase()) {
            setNotice('Departure and destination locations must be different.');
            return;
        }
        setSearch({ ...draft });
        setPage(1);
        setExpanded(null);
        setNotice('');
    };

    const book = (trip) => {
        const routeTitle = `${trip.from} → ${trip.to} (${trip.name} · ${trip.depart})`;
        const params = new URLSearchParams({
            type: 'Transport',
            scheduleId: String(trip.id),
            price: String(trip.price),
            unitPrice: String(trip.price),
            routeName: routeTitle,
            date: trip.departureDate || search.date || today(),
        });
        navigate(`/booking?${params.toString()}`);
    };

    return (
        <main className="ktr-page">
            <section className="ktr-hero">
                <div className="ktr-container">
                    <div className="ktr-breadcrumb">Home / Transportation</div>
                    <div className="ktr-kicker">KARNEL TRAVELS · INTER-PROVINCIAL FLEET</div>
                    <h1>Road Transportation & Schedules</h1>
                    <p>Comfortable inter-provincial road journeys. Compare tourist coaches, sleeper buses, and luxury limousines directly from our live schedule database.</p>
                </div>
            </section>

            <div className="ktr-container ktr-main">
                <section className="ktr-search">
                    <div className="ktr-modes" role="tablist" aria-label="Vehicle category">
                        {VEHICLE_TABS.map((m) => (
                            <button
                                role="tab"
                                aria-selected={activeVehicleTab === m.id}
                                key={m.id}
                                className={activeVehicleTab === m.id ? 'selected' : ''}
                                onClick={() => {
                                    setActiveVehicleTab(m.id);
                                    setPage(1);
                                }}
                            >
                                <span>{m.icon}</span>
                                {m.name}
                            </button>
                        ))}
                    </div>

                    <form onSubmit={submit}>
                        <div className="ktr-search-grid">
                            <label>
                                <span>From (Departure)</span>
                                <select value={draft.from} onChange={(e) => updateDraft('from', e.target.value)}>
                                    <option value="">All Departure Cities</option>
                                    {fromLocations.map((x) => (
                                        <option key={x} value={x}>{x}</option>
                                    ))}
                                </select>
                            </label>

                            <button
                                type="button"
                                className="ktr-swap"
                                title="Swap locations"
                                onClick={() => setDraft((s) => ({ ...s, from: s.to, to: s.from }))}
                            >
                                ⇄
                            </button>

                            <label>
                                <span>To (Destination)</span>
                                <select value={draft.to} onChange={(e) => updateDraft('to', e.target.value)}>
                                    <option value="">All Destination Cities</option>
                                    {toLocations.map((x) => (
                                        <option key={x} value={x}>{x}</option>
                                    ))}
                                </select>
                            </label>

                            <label>
                                <span>Departure date <em>(optional)</em></span>
                                <input
                                    type="date"
                                    value={draft.date}
                                    onChange={(e) => updateDraft('date', e.target.value)}
                                />
                            </label>

                            <label>
                                <span>Time window</span>
                                <select value={draft.time} onChange={(e) => updateDraft('time', e.target.value)}>
                                    {WINDOWS.map((w) => (
                                        <option key={w.id} value={w.id}>{w.name}</option>
                                    ))}
                                </select>
                            </label>

                            <button className="ktr-search-submit" type="submit">
                                ⌕ Search schedules
                            </button>
                        </div>
                    </form>
                </section>

                {notice && (
                    <div className="ktr-notice" role="status">
                        <span>{notice}</span>
                        <button onClick={() => setNotice('')} aria-label="Dismiss">×</button>
                    </div>
                )}

                <div className="ktr-results-layout">
                    <aside className={`ktr-sidebar ${showFilters ? 'visible' : ''}`}>
                        <div className="ktr-sidebar-heading">
                            <h2>Filters</h2>
                            <button type="button" onClick={reset}>Reset all</button>
                        </div>

                        <div className="ktr-filter-section">
                            <div className="ktr-filter-heading">
                                <span>Vehicle Type</span>
                            </div>
                            <div>
                                {allVariants.map((v) => (
                                    <FilterCheck
                                        key={v}
                                        label={v}
                                        checked={variants.includes(v)}
                                        onChange={(x) => { toggle(v, x, setVariants); setPage(1); }}
                                    />
                                ))}
                            </div>
                        </div>

                        <div className="ktr-filter-section">
                            <div className="ktr-filter-heading">
                                <span>Vehicle / Operator</span>
                            </div>
                            <div>
                                {allOperators.map((v) => (
                                    <FilterCheck
                                        key={v}
                                        label={v}
                                        checked={operators.includes(v)}
                                        onChange={(x) => { toggle(v, x, setOperators); setPage(1); }}
                                    />
                                ))}
                            </div>
                        </div>

                        <div className="ktr-filter-section">
                            <div className="ktr-filter-heading">
                                <span>Departure Time</span>
                            </div>
                            <div className="ktr-time-grid">
                                {WINDOWS.map((w) => (
                                    <button
                                        type="button"
                                        key={w.id}
                                        className={sidebarTime === w.id ? 'selected' : ''}
                                        onClick={() => { setSidebarTime(w.id); setPage(1); }}
                                    >
                                        {w.name}
                                    </button>
                                ))}
                            </div>
                        </div>

                        <div className="ktr-filter-section">
                            <div className="ktr-filter-heading">
                                <span>Availability</span>
                            </div>
                            <FilterCheck
                                label="Available seats only"
                                checked={onlyAvailable}
                                onChange={(val) => { setOnlyAvailable(val); setPage(1); }}
                            />
                        </div>
                    </aside>

                    <section className="ktr-results">
                        <div className="ktr-results-head">
                            <div>
                                <span className="ktr-eyebrow">LIVE SCHEDULES</span>
                                <h2>
                                    {search.from || 'All Origins'} <span>→</span> {search.to || 'All Destinations'}
                                </h2>
                                <p>{filtered.length} scheduled departure(s) found</p>
                            </div>
                            <div className="ktr-results-actions">
                                <button type="button" className="ktr-mobile-filter" onClick={() => setShowFilters((x) => !x)}>
                                    ☷ Filters
                                </button>
                                <label>
                                    Sort by{' '}
                                    <select value={sort} onChange={(e) => { setSort(e.target.value); setPage(1); }}>
                                        {SORT_OPTIONS.map((s) => <option key={s}>{s}</option>)}
                                    </select>
                                </label>
                            </div>
                        </div>

                        {loading ? (
                            <div className="text-center py-5">
                                <div className="spinner-border text-primary"></div>
                                <p className="mt-2 text-muted">Loading live transport schedules...</p>
                            </div>
                        ) : (
                            <div className="ktr-trip-list">
                                {visible.map((t) => (
                                    <BusTripCard
                                        key={t.id}
                                        trip={t}
                                        expanded={expanded === t.id}
                                        onToggle={() => {
                                            setExpanded((x) => (x === t.id ? null : t.id));
                                            setTab('Pick-up / Drop-off');
                                        }}
                                        tab={tab}
                                        setTab={setTab}
                                        onBook={book}
                                        requiredSeats={1}
                                    />
                                ))}
                                {!visible.length && (
                                    <div className="ktr-empty">
                                        <div>⌕</div>
                                        <h3>No matching trips</h3>
                                        <p>Try clearing the date/location filter to see all available departures.</p>
                                        <button type="button" onClick={reset}>Show All Schedules</button>
                                    </div>
                                )}
                            </div>
                        )}

                        {pages > 1 && (
                            <nav className="ktr-pagination" aria-label="Results pages">
                                <button disabled={currentPage === 1} onClick={() => { setPage((p) => p - 1); setExpanded(null); }}>
                                    ‹ Previous
                                </button>
                                {paginationRange.map((item, idx) =>
                                    item === '...' ? (
                                        <span key={`ellipsis-${idx}`} className="px-2 text-muted">…</span>
                                    ) : (
                                        <button
                                            className={currentPage === item ? 'current' : ''}
                                            key={item}
                                            onClick={() => { setPage(item); setExpanded(null); }}
                                        >
                                            {item}
                                        </button>
                                    )
                                )}
                                <button disabled={currentPage === pages} onClick={() => { setPage((p) => p + 1); setExpanded(null); }}>
                                    Next ›
                                </button>
                            </nav>
                        )}
                    </section>
                </div>
            </div>
        </main>
    );
}