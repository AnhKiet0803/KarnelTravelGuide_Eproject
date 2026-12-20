import { useEffect, useMemo, useState } from 'react';
import { Link, useParams } from 'react-router-dom';
import { tourService, money } from '../../services/tourService';
import { addRecentlyViewed } from '../../utils/recentlyViewed';
import { filterUpcomingDepartures } from '../../utils/dateFilters';
import { trackExperienceView } from '../../api/aiApi';
import RecommendedExperiences from '../../components/RecommendedExperiences';
import '../../styles/tour-detail.css';

const fallbackImage = 'https://images.unsplash.com/photo-1528127269322-539801943592?w=1200';

const dateLabel = (date) => {
    if (!date) return '';
    const d = new Date(`${date}T00:00:00`);
    return Number.isNaN(d.getTime()) ? date : d.toLocaleDateString('en-US', { weekday: 'short', day: '2-digit', month: 'short', year: 'numeric' });
};

export default function TourDetailPage() {
    const { id } = useParams();
    const [tour, setTour] = useState(null);
    const [all, setAll] = useState([]);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState('');
    const [photo, setPhoto] = useState(0);
    const [selectedDeparture, setSelectedDeparture] = useState(null);
    const [openDays, setOpenDays] = useState([0]);

    useEffect(() => {
        let mounted = true;
        setLoading(true);
        setError('');
        setTour(null);
        setPhoto(0);
        setSelectedDeparture(null);
        setOpenDays([0]);
        if (id) {
            addRecentlyViewed('TOUR', id);
            trackExperienceView('TOUR', id);
        }

        Promise.all([tourService.get(id), tourService.list()])
            .then(([current, items]) => {
                if (mounted) {
                    setTour(current);
                    setAll(Array.isArray(items) ? items : []);
                    const upcoming = filterUpcomingDepartures(current?.departures);
                    if (upcoming.length > 0) {
                        setSelectedDeparture(upcoming[0]);
                    }
                }
            })
            .catch(e => {
                if (mounted) setError(e?.message || 'Unable to load tour information');
            })
            .finally(() => {
                if (mounted) setLoading(false);
            });

        return () => { mounted = false; };
    }, [id]);

    const photos = useMemo(() => {
        if (!tour) return [];
        return [...new Set([tour.image, ...(Array.isArray(tour.images) ? tour.images : [])].filter(Boolean))];
    }, [tour]);

    const itineraries = useMemo(() => (Array.isArray(tour?.itinerary) ? tour.itinerary : []), [tour]);
    const departures = useMemo(() => filterUpcomingDepartures(tour?.departures), [tour]);
    const combos = useMemo(() => (Array.isArray(tour?.includedServicesList) ? tour.includedServicesList : []), [tour]);
    const spots = useMemo(() => (Array.isArray(tour?.tourSpots) ? tour.tourSpots : []), [tour]);

    const hotelCombo = combos.find(c => c.serviceRole === 'ACCOMMODATION' || c.providerName);
    const transportCombo = combos.find(c => c.serviceRole === 'TRANSPORT' || c.vehicleName);
    const related = all.filter(t => String(t.id) !== String(id) && t.status === 'active').slice(0, 3);

    if (loading) return <main className="ktd-state"><div className="spinner-border text-primary me-2"></div> Loading tour details...</main>;
    if (error) return <main className="ktd-state" role="alert">Unable to load tour: {error}</main>;
    if (!tour || tour.status !== 'active') return <main className="ktd-state">Tour not found. <Link to="/tours">Browse tours</Link></main>;

    const currentPrice = selectedDeparture?.Price ?? selectedDeparture?.priceOverride ?? tour.price;
    const bookingUrl = `/booking?type=Tour&tourId=${encodeURIComponent(tour.id)}&tourName=${encodeURIComponent(tour.title)}${selectedDeparture?.DepartureId ? `&departureId=${selectedDeparture.DepartureId}` : ''}${selectedDeparture?.Date ? `&date=${encodeURIComponent(selectedDeparture.Date)}` : ''}&price=${encodeURIComponent(currentPrice)}`;

    return (
        <main className="ktd-page">
            <div className="ktd-container">
                <nav className="ktd-breadcrumb">
                    <Link to="/">Home</Link>
                    <span>/</span>
                    <Link to="/tours">Tours</Link>
                    <span>/</span>
                    <span>{tour.title}</span>
                </nav>

                <header className="ktd-header">
                    <div>
                        <span className="ktd-eyebrow">KARNEL TRAVELS · ALL-INCLUSIVE PACKAGE</span>
                        <h1>{tour.title}</h1>
                        <div className="ktd-meta">
                            <span><i className="bi bi-geo-alt-fill text-danger me-1"></i> {tour.destination}</span>
                            {tour.departure && <span><i className="bi bi-cursor-fill text-primary me-1"></i> Departure: {tour.departure}</span>}
                            <span><i className="bi bi-clock-fill text-warning me-1"></i> {tour.DurationLabel || `${tour.duration}D/${Math.max(0, tour.duration - 1)}N`}</span>
                            <span><i className="bi bi-upc-scan me-1"></i> Tour Code: {tour.code || `TOUR-${String(tour.id).padStart(4, '0')}`}</span>
                        </div>
                    </div>
                    <div className="ktd-rating-summary">
                        <strong>5.0 <span>/ 5</span></strong>
                        <span className="ktd-stars">★★★★★</span>
                        <small>Certified Experience</small>
                    </div>
                </header>

                {/* Full-width Hero Gallery */}
                <section className="ktd-gallery ktd-gallery-wide" aria-label="Tour photos">
                    <div className="ktd-photo-wrap">
                        <img className="ktd-photo" src={photos[photo] || fallbackImage} alt={tour.title} />
                    </div>
                    {photos.length > 1 && (
                        <div className="ktd-thumbs">
                            {photos.map((src, i) => (
                                <button
                                    type="button"
                                    key={src}
                                    className={photo === i ? 'active' : ''}
                                    onClick={() => setPhoto(i)}
                                    aria-label={`View photo ${i + 1}`}
                                >
                                    <img src={src} alt={`Tour photo ${i + 1}`} />
                                </button>
                            ))}
                        </div>
                    )}
                </section>

                {/* 2-Column Layout: Left Details + Right Sticky Booking Sidebar */}
                <div className="ktd-content-grid">
                    <div className="ktd-main-column">
                        {/* Combo Highlights Banner */}
                        {(hotelCombo || transportCombo) && (
                            <section className="p-4 bg-light rounded-4 border mb-5 shadow-sm">
                                <span className="ktd-eyebrow text-primary">INCLUDED COMBO SERVICES</span>
                                <h2 className="h4 fw-bold mb-3">Premium Stays & Transportation Included</h2>
                                <div className="row g-3">
                                    {hotelCombo && (
                                        <div className="col-12 col-md-6">
                                            <div className="p-3 bg-white rounded-3 border h-100">
                                                <div className="d-flex align-items-center gap-2 mb-2">
                                                    <span className="badge bg-primary-subtle text-primary p-2 rounded-circle">
                                                        <i className="bi bi-building fs-5"></i>
                                                    </span>
                                                    <div>
                                                        <small className="text-muted text-uppercase fw-bold">Hotel / Resort Stay</small>
                                                        <h3 className="h6 fw-bold mb-0 text-dark">{hotelCombo.providerName || 'Luxury 4–5 Star Hotel'}</h3>
                                                    </div>
                                                </div>
                                                <p className="small text-secondary mb-0">
                                                    {hotelCombo.note || 'Deluxe room standards with complimentary daily buffet breakfast.'}
                                                </p>
                                            </div>
                                        </div>
                                    )}

                                    {transportCombo && (
                                        <div className="col-12 col-md-6">
                                            <div className="p-3 bg-white rounded-3 border h-100">
                                                <div className="d-flex align-items-center gap-2 mb-2">
                                                    <span className="badge bg-success-subtle text-success p-2 rounded-circle">
                                                        <i className="bi bi-bus-front fs-5"></i>
                                                    </span>
                                                    <div>
                                                        <small className="text-muted text-uppercase fw-bold">Transport Fleet</small>
                                                        <h3 className="h6 fw-bold mb-0 text-dark">{transportCombo.vehicleName || 'Modern Tour Vehicle'}</h3>
                                                    </div>
                                                </div>
                                                <p className="small text-secondary mb-0">
                                                    {transportCombo.note || 'Modern Limousine or Universe coach with leather reclining seats, Wi-Fi, and air conditioning.'}
                                                </p>
                                            </div>
                                        </div>
                                    )}
                                </div>
                            </section>
                        )}

                        {/* Overview */}
                        <section className="ktd-section">
                            <div className="ktd-section-title">
                                <span className="ktd-eyebrow">OVERVIEW</span>
                                <h2>Tour Highlights & Overview</h2>
                            </div>
                            <div className="ktd-panel">
                                <p className="lead fs-6 mb-3">{tour.shortIntro || tour.description}</p>
                                {tour.overviewDescription && tour.overviewDescription !== tour.shortIntro && (
                                    <p className="text-secondary">{tour.overviewDescription}</p>
                                )}
                            </div>
                        </section>

                        {/* Departure Dates Selector */}
                        <section className="ktd-section">
                            <div className="ktd-section-title">
                                <span className="ktd-eyebrow">DEPARTURES</span>
                                <h2>Available Departure Schedules</h2>
                            </div>
                            {departures.length > 0 ? (
                                <div className="table-responsive">
                                    <table className="table table-hover align-middle border rounded-3 bg-white">
                                        <thead className="table-light small">
                                            <tr>
                                                <th>Departure Date</th>
                                                <th>Return Date</th>
                                                <th>Remaining Slots</th>
                                                <th>Package Price</th>
                                                <th>Status</th>
                                                <th>Action</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            {departures.map((d, idx) => {
                                                const isSelected = selectedDeparture?.DepartureId === d.DepartureId || (!selectedDeparture && idx === 0);
                                                const seats = d.Seats ?? d.remainingSlots ?? 20;
                                                const priceItem = d.Price ?? d.priceOverride ?? tour.price;

                                                return (
                                                    <tr key={d.DepartureId || idx} className={isSelected ? 'table-primary' : ''}>
                                                        <td className="fw-semibold">
                                                            <i className="bi bi-calendar-event me-2 text-primary"></i>
                                                            {dateLabel(d.Date || d.departureDate)}
                                                        </td>
                                                        <td className="text-muted">
                                                            {d.ReturnDate ? dateLabel(d.ReturnDate) : 'As scheduled'}
                                                        </td>
                                                        <td>
                                                            <span className="badge bg-success-subtle text-success fw-bold">
                                                                {seats} seats left
                                                            </span>
                                                        </td>
                                                        <td className="fw-bold text-dark">
                                                            {money(priceItem)}
                                                        </td>
                                                        <td>
                                                            <span className="badge bg-light text-dark border">
                                                                {d.Status || 'Available'}
                                                            </span>
                                                        </td>
                                                        <td>
                                                            <button
                                                                type="button"
                                                                className={`btn btn-sm ${isSelected ? 'btn-primary' : 'btn-outline-primary'}`}
                                                                onClick={() => setSelectedDeparture(d)}
                                                            >
                                                                {isSelected ? '✓ Selected' : 'Select Date'}
                                                            </button>
                                                        </td>
                                                    </tr>
                                                );
                                            })}
                                        </tbody>
                                    </table>
                                </div>
                            ) : (
                                <div className="ktd-panel ktd-muted">
                                    No fixed departures scheduled at this moment. Please reach out to our concierge for custom dates.
                                </div>
                            )}
                        </section>

                        {/* Itinerary */}
                        <section className="ktd-section">
                            <div className="ktd-section-title">
                                <span className="ktd-eyebrow">DETAILED ITINERARY</span>
                                <h2>Day-by-Day Journey</h2>
                            </div>
                            <div className="ktd-accordion">
                                {itineraries.length > 0 ? (
                                    itineraries.map((day, i) => {
                                        const isOpen = openDays.includes(i);
                                        const daySpots = spots.filter(s => s.visitDay === (day.DayNumber || (i + 1)));

                                        return (
                                            <div className="ktd-accordion-item" key={day.ItineraryId || i}>
                                                <button
                                                    type="button"
                                                    aria-expanded={isOpen}
                                                    onClick={() => setOpenDays(prev => prev.includes(i) ? prev.filter(x => x !== i) : [...prev, i])}
                                                >
                                                    <span className="ktd-day">{String(day.DayNumber || (i + 1)).padStart(2, '0')}</span>
                                                    <div className="text-start flex-grow-1 ms-2">
                                                        <strong className="d-block">{day.Title}</strong>
                                                        {day.MealsIncluded && (
                                                            <small className="text-muted">
                                                                <i className="bi bi-egg-fried me-1"></i> Meals: {day.MealsIncluded}
                                                            </small>
                                                        )}
                                                    </div>
                                                    <span className="ktd-plus">{isOpen ? '−' : '+'}</span>
                                                </button>

                                                {isOpen && (
                                                    <div className="p-3 bg-white border-top">
                                                        <p className="mb-3 text-secondary" style={{ lineHeight: '1.7' }}>
                                                            {day.Description || 'Discover exceptional destinations along this curated route.'}
                                                        </p>

                                                        {daySpots.length > 0 && (
                                                            <div className="mt-3 pt-3 border-top">
                                                                <small className="fw-bold text-uppercase text-muted d-block mb-2">
                                                                    Visited Attractions:
                                                                </small>
                                                                <div className="d-flex flex-wrap gap-2">
                                                                    {daySpots.map((sp) => (
                                                                        <Link
                                                                            key={sp.spotId}
                                                                            to={`/destinations/${sp.spotId}`}
                                                                            className="badge bg-light text-primary border p-2 text-decoration-none d-flex align-items-center gap-1"
                                                                        >
                                                                            <i className="bi bi-compass"></i>
                                                                            <span>{sp.spotName}</span>
                                                                        </Link>
                                                                    ))}
                                                                </div>
                                                            </div>
                                                        )}
                                                    </div>
                                                )}
                                            </div>
                                        );
                                    })
                                ) : (
                                    <p className="ktd-empty-text">Detailed itinerary information will be updated soon.</p>
                                )}
                            </div>
                        </section>

                        {/* Policies & Inclusions */}
                        <section className="ktd-section">
                            <div className="ktd-section-title">
                                <span className="ktd-eyebrow">TERMS & INCLUSIONS</span>
                                <h2>Inclusions, Exclusions & Policies</h2>
                            </div>
                            <div className="row g-3">
                                <div className="col-12 col-md-6">
                                    <div className="p-3 bg-white rounded-3 border h-100">
                                        <h3 className="h6 fw-bold text-success mb-2">
                                            <i className="bi bi-check-circle-fill me-2"></i>What's Included
                                        </h3>
                                        <div className="small text-secondary" style={{ whiteSpace: 'pre-line' }}>
                                            {tour.Included || '- Round-trip premium transport\n- 4-5 star hotel accommodation\n- Scheduled meals per itinerary\n- Sightseeing admission tickets\n- Professional English/Vietnamese guide & travel insurance'}
                                        </div>
                                    </div>
                                </div>
                                <div className="col-12 col-md-6">
                                    <div className="p-3 bg-white rounded-3 border h-100">
                                        <h3 className="h6 fw-bold text-danger mb-2">
                                            <i className="bi bi-x-circle-fill me-2"></i>What's Excluded
                                        </h3>
                                        <div className="small text-secondary" style={{ whiteSpace: 'pre-line' }}>
                                            {tour.Excluded || '- Personal expenses outside the itinerary\n- Beverages ordered during meals\n- Single room surcharge where applicable'}
                                        </div>
                                    </div>
                                </div>
                                {tour.ChildPolicy && (
                                    <div className="col-12">
                                        <div className="p-3 bg-white rounded-3 border">
                                            <h3 className="h6 fw-bold text-primary mb-2">
                                                <i className="bi bi-info-circle-fill me-2"></i>Child Policy & Cancellation Terms
                                            </h3>
                                            <div className="small text-secondary" style={{ whiteSpace: 'pre-line' }}>
                                                {tour.ChildPolicy}
                                            </div>
                                        </div>
                                    </div>
                                )}
                            </div>
                        </section>
                    </div>

                    {/* Sticky Right Sidebar: Booking Card + Concierge */}
                    <aside className="ktd-side-column ktd-sticky-sidebar">
                        <div className="ktd-booking">
                            <span className="ktd-eyebrow">ALL-INCLUSIVE RATE</span>
                            <h2>Book This Tour</h2>

                            <div className="ktd-booking-detail">
                                <span>Destination</span>
                                <strong>{tour.destination}</strong>
                            </div>
                            <div className="ktd-booking-detail">
                                <span>Duration</span>
                                <strong>{tour.DurationLabel || `${tour.duration} days`}</strong>
                            </div>
                            {selectedDeparture && (
                                <div className="ktd-booking-detail">
                                    <span>Departure Date</span>
                                    <strong className="text-primary">{dateLabel(selectedDeparture.Date || selectedDeparture.departureDate)}</strong>
                                </div>
                            )}
                            {selectedDeparture?.Seats > 0 && (
                                <div className="ktd-booking-detail">
                                    <span>Available Slots</span>
                                    <strong className="text-success"><i className="bi bi-people-fill me-1"></i>{selectedDeparture.Seats} seats remaining</strong>
                                </div>
                            )}

                            <div className="ktd-booking-price">
                                <span>Price per guest</span>
                                <strong>{money(currentPrice)}</strong>
                            </div>

                            <div className="ktd-booking-perks">
                                <span><i className="bi bi-check-circle-fill text-success me-1"></i> Luxury hotel accommodation included</span>
                                <span><i className="bi bi-check-circle-fill text-success me-1"></i> Dedicated transfer vehicle included</span>
                                <span><i className="bi bi-check-circle-fill text-success me-1"></i> Secure global checkout via PayPal</span>
                            </div>

                            {departures.length > 0 && selectedDeparture ? (
                                <Link
                                    className="ktd-primary"
                                    to={bookingUrl}
                                    state={{ tourId: tour.id, tour, selectedDeparture, price: currentPrice }}
                                >
                                    Proceed to Booking <i className="bi bi-arrow-right ms-1"></i>
                                </Link>
                            ) : (
                                <button
                                    type="button"
                                    className="ktd-primary"
                                    disabled
                                    style={{ opacity: 0.6, cursor: 'not-allowed', width: '100%', border: 'none' }}
                                >
                                    No Upcoming Departures
                                </button>
                            )}
                        </div>

                        <div className="ktd-help">
                            <span className="ktd-eyebrow">24/7 CONCIERGE</span>
                            <h3>Need help planning?</h3>
                            <p>Our dedicated travel specialists are available around the clock to tailor your itinerary.</p>
                            <Link to="/contact">Contact Concierge &rarr;</Link>
                        </div>
                    </aside>
                </div>

                {/* Related Tours */}
                {related.length > 0 && (
                    <section className="ktd-section ktd-related-section">
                        <div className="ktd-section-title">
                            <span className="ktd-eyebrow">EXPLORE MORE</span>
                            <h2>Related Journeys You May Like</h2>
                        </div>
                        <div className="ktd-related">
                            {related.map(t => (
                                <article key={t.id}>
                                    <Link to={`/tours/${t.id}`}>
                                        <img src={t.image || fallbackImage} alt={t.title} loading="lazy" />
                                        <div>
                                            <small>📍 {t.destination} · {t.duration} days</small>
                                            <h3>{t.title}</h3>
                                            <p>From <strong>{money(t.price)}</strong></p>
                                            <span>View details &rarr;</span>
                                        </div>
                                    </Link>
                                </article>
                            ))}
                        </div>
                    </section>
                )}

                <div className="mt-4">
                    <RecommendedExperiences
                        badgeText="TRAVELERS ALSO BOOKED"
                        title="Popular Journeys Near This Destination"
                        subtitle="Top-rated tours and resorts around the destination you are viewing."
                        count={3}
                        excludeKey={`TOUR_${id}`}
                    />
                </div>
            </div>
        </main>
    );
}