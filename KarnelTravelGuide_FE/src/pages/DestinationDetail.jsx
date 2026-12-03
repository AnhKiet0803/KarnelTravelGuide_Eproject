import { useEffect, useState } from 'react';
import { Link, useNavigate, useParams } from 'react-router-dom';
import '../styles/destinations/DestinationDetail.css';
import { getDestinationDetail } from '../data/destinationDetailSource';
import { listTours } from '../data/adminToursStore';
import { getApprovedFeedbacks, sendContact } from '../api/publicApi';
import { addRecentlyViewed } from '../utils/recentlyViewed';
import { trackExperienceView } from '../api/aiApi';
import RecommendedExperiences from '../components/RecommendedExperiences';

const money = (value) => {
  const val = Number(value) || 0;
  if (val <= 0) return 'Free entry';
  if (val < 5000) {
    return new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD' }).format(val);
  }
  return `${Math.round(val).toLocaleString('en-US')} VND`;
};

const FALLBACK_IMAGES = [
  'https://images.unsplash.com/photo-1528127269322-539801943592?auto=format&fit=crop&w=1400&q=85',
  'https://images.unsplash.com/photo-1500534623283-312aade485b7?auto=format&fit=crop&w=1000&q=85',
  'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?auto=format&fit=crop&w=1000&q=85',
  'https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?auto=format&fit=crop&w=1000&q=85',
  'https://images.unsplash.com/photo-1488646953014-85cb44e25828?auto=format&fit=crop&w=1000&q=85',
];

function GalleryImage({ src, fallback, alt, className = '', onClick, children }) {
  const [failed, setFailed] = useState(false);
  useEffect(() => setFailed(false), [src]);
  return (
    <button type="button" className={`dd-gallery-tile ${className}`} onClick={onClick} aria-label={`View photo: ${alt}`}>
      <img src={failed ? fallback : src} onError={() => setFailed(true)} alt={alt} loading="lazy" />
      {children}
    </button>
  );
}

const icon = (name, extra = '') => <i className={`bi bi-${name} ${extra}`} aria-hidden="true" />;

export default function DestinationDetail() {
  const { id } = useParams();
  const navigate = useNavigate();
  const [spot, setSpot] = useState(null);
  const [relatedTours, setRelatedTours] = useState([]);
  const [reviews, setReviews] = useState([]);
  const [loading, setLoading] = useState(true);
  const [loadError, setLoadError] = useState('');

  const [saved, setSaved] = useState(false);
  const [galleryOpen, setGalleryOpen] = useState(false);
  const [activePhoto, setActivePhoto] = useState(0);
  const [tab, setTab] = useState('book');
  const [date, setDate] = useState(new Date(Date.now() + 86400000).toISOString().slice(0, 10));
  const [adults, setAdults] = useState(1);
  const [notice, setNotice] = useState('');

  // Inquiry state
  const [inqName, setInqName] = useState('');
  const [inqEmail, setInqEmail] = useState('');
  const [inqMessage, setInqMessage] = useState('');
  const [sendingInq, setSendingInq] = useState(false);

  useEffect(() => {
    let cancelled = false;
    if (id) {
      addRecentlyViewed('SPOT', id);
      trackExperienceView('SPOT', id);
    }
    setLoading(true);
    setLoadError('');
    setSpot(null);

    Promise.all([
      getDestinationDetail(id),
      listTours().catch(() => []),
      getApprovedFeedbacks('SPOT', id).catch(() => []),
    ])
      .then(([result, allTours, spotReviews]) => {
        if (cancelled) return;
        setSpot(result);
        if (result && Array.isArray(allTours)) {
          const locText = String(result.location || '').toLowerCase();
          const matched = allTours.filter((t) => {
            if (!t.IsActive) return false;
            const hasSpot = (t.tourSpots || []).some((sp) => String(sp.spotId) === String(id));
            const sameLoc = t.destination && locText.includes(String(t.destination).toLowerCase());
            return hasSpot || sameLoc;
          });
          setRelatedTours(matched.length > 0 ? matched : allTours.filter((t) => t.IsActive).slice(0, 3));
        }
        setReviews(Array.isArray(spotReviews) ? spotReviews : []);
      })
      .catch((error) => {
        if (!cancelled) setLoadError(error.message || 'Unable to load destination.');
      })
      .finally(() => {
        if (!cancelled) setLoading(false);
      });
    return () => { cancelled = true; };
  }, [id]);

  useEffect(() => {
    setSaved(false);
    setGalleryOpen(false);
    setActivePhoto(0);
    setNotice('');
  }, [id]);

  useEffect(() => {
    if (!galleryOpen) return;
    const onKey = (event) => {
      if (event.key === 'Escape') setGalleryOpen(false);
      if (event.key === 'ArrowRight') setActivePhoto((x) => (x + 1) % (spot?.images?.length || 1));
      if (event.key === 'ArrowLeft') setActivePhoto((x) => (x + (spot?.images?.length || 1) - 1) % (spot?.images?.length || 1));
    };
    window.addEventListener('keydown', onKey);
    return () => window.removeEventListener('keydown', onKey);
  }, [galleryOpen, spot]);

  if (loading) return <main className="dd-not-found"><h1>Loading destination...</h1></main>;
  if (loadError) return <main className="dd-not-found"><h1>Unable to load destination</h1><p>{loadError}</p><Link to="/destinations">Back to destinations</Link></main>;
  if (!spot) return <main className="dd-not-found"><h1>Destination not found</h1><p>We couldn't find this destination.</p><Link to="/destinations">Back to destinations</Link></main>;

  const primaryTour = relatedTours[0] || null;

  const openPhoto = (index) => { setActivePhoto(index); setGalleryOpen(true); };
  const share = async () => {
    try {
      if (navigator.share) await navigator.share({ title: spot.name, url: window.location.href });
      else { await navigator.clipboard.writeText(window.location.href); setNotice('Page link copied to clipboard.'); }
    } catch (err) { if (err.name !== 'AbortError') setNotice('Could not share this page.'); }
  };

  const handleBookTour = (event) => {
    event.preventDefault();
    if (primaryTour) {
      const dep = primaryTour.departures?.[0];
      const params = new URLSearchParams({
        type: 'Tour',
        tourId: String(primaryTour.TourId || primaryTour.id),
        tourName: primaryTour.TourName || primaryTour.title,
        price: String(primaryTour.Price || primaryTour.price || 150),
      });
      if (dep?.DepartureId) params.set('departureId', String(dep.DepartureId));
      if (date) params.set('date', date);
      navigate(`/booking?${params.toString()}`);
    } else {
      navigate('/tours');
    }
  };

  const handleSendInquiry = async (event) => {
    event.preventDefault();
    setSendingInq(true);
    setNotice('');
    try {
      await sendContact({
        fullName: inqName,
        email: inqEmail,
        subject: `Destination Inquiry: ${spot.name}`,
        message: inqMessage,
      });
      setNotice('Thank you! Your inquiry has been sent to our travel specialists.');
      setInqName('');
      setInqEmail('');
      setInqMessage('');
    } catch (err) {
      setNotice(err.message || 'Could not send inquiry. Please try again.');
    } finally {
      setSendingInq(false);
    }
  };

  const gallery = spot.images?.length ? spot.images : FALLBACK_IMAGES.slice(0, 3);
  const facts = [
    { icon: 'geo-alt', label: 'Location', value: spot.location },
    { icon: 'compass', label: 'Category', value: spot.type },
    ...(spot.openingHours ? [{ icon: 'clock', label: 'Opening Hours', value: spot.openingHours }] : []),
    ...(spot.ticketPriceInfo ? [{ icon: 'ticket-perforated', label: 'Admission', value: spot.ticketPriceInfo }] : []),
  ];

  return (
    <main className="destination-detail">
      <div className="dd-shell">
        <nav className="dd-breadcrumb" aria-label="Breadcrumb">
          <Link to="/">{icon('house')} Home</Link><span>-</span><Link to="/destinations">Destinations</Link><span>-</span><span aria-current="page">{spot.name}</span>
        </nav>

        <div className="dd-heading-row">
          <div>
            <h1>Discover {spot.name}</h1>
            <div className="dd-subheading">
              {icon('geo-alt')} {spot.addressDetail ? `${spot.addressDetail} (${spot.location})` : spot.location}
            </div>
          </div>
          <div className="dd-header-actions">
            <button type="button" className="dd-outline-btn" onClick={share}>{icon('share')} Share</button>
            <button type="button" className={`dd-outline-btn ${saved ? 'is-saved' : ''}`} onClick={() => setSaved((s) => !s)} aria-pressed={saved}>{icon(saved ? 'heart-fill' : 'heart')} {saved ? 'Saved' : 'Save'}</button>
          </div>
        </div>

        <div className="dd-gallery" aria-label="Destination photo gallery">
          {gallery.map((src, index) => (
            <GalleryImage
              key={`${src}-${index}`}
              src={src}
              fallback={FALLBACK_IMAGES[index % FALLBACK_IMAGES.length]}
              alt={`${spot.name} photo ${index + 1}`}
              className={index === 0 ? 'dd-gallery-main' : ''}
              onClick={() => openPhoto(index)}
            >
              {index === gallery.length - 1 && gallery.length > 1 && (
                <span className="dd-view-all">{icon('images')} Show all photos</span>
              )}
            </GalleryImage>
          ))}
        </div>

        <div className="dd-content-grid">
          <div className="dd-content-main">
            <div className="dd-facts">
              {facts.map((fact) => (
                <div className="dd-fact" key={fact.label}>
                  <span className="dd-fact-icon">{icon(fact.icon)}</span>
                  <span>
                    <small>{fact.label}</small>
                    <strong>{fact.value}</strong>
                  </span>
                </div>
              ))}
            </div>

            <section className="dd-section">
              <h2>Overview & Travel Guide</h2>
              <p style={{ whiteSpace: 'pre-line' }}>{spot.overview}</p>
            </section>

            {spot.highlights?.length > 0 && (
              <section className="dd-section dd-highlights">
                <h2>Highlights</h2>
                <div className="dd-highlight-grid">
                  {spot.highlights.map((highlight) => (
                    <div key={highlight}>
                      {icon('check-circle')}
                      <span>{highlight}</span>
                    </div>
                  ))}
                </div>
              </section>
            )}

            {relatedTours.length > 0 && (
              <section className="dd-section">
                <h2>Featured Tours Visiting This Destination</h2>
                <div className="row g-3 mt-1">
                  {relatedTours.slice(0, 3).map((t) => (
                    <div key={t.TourId || t.id} className="col-md-6">
                      <div className="p-3 bg-white rounded-3 border h-100 d-flex flex-column justify-content-between">
                        <div>
                          <span className="badge bg-primary-subtle text-primary mb-2">{t.DurationLabel}</span>
                          <h3 className="h6 fw-bold mb-1">
                            <Link to={`/tours/${t.TourId || t.id}`} className="text-decoration-none text-dark">
                              {t.TourName || t.title}
                            </Link>
                          </h3>
                          <p className="small text-muted mb-2">{t.shortIntro || t.description}</p>
                        </div>
                        <div className="d-flex justify-content-between align-items-center pt-2 border-top">
                          <strong className="text-primary">{money(t.Price || t.price)}</strong>
                          <Link to={`/tours/${t.TourId || t.id}`} className="btn btn-sm btn-outline-primary">
                            View Tour &rarr;
                          </Link>
                        </div>
                      </div>
                    </div>
                  ))}
                </div>
              </section>
            )}

            <section className="dd-section dd-reviews">
              <div className="dd-reviews-head">
                <h2>Traveler Reviews</h2>
                <Link to="/feedback" className="btn btn-sm btn-outline-primary">Write a review</Link>
              </div>
              {reviews.length > 0 ? (
                <div className="d-grid gap-3">
                  {reviews.map((rv) => (
                    <div key={rv.feedbackId} className="p-3 bg-white rounded-3 border">
                      <div className="d-flex justify-content-between">
                        <strong>{rv.fullName}</strong>
                        <span className="text-warning">{'★'.repeat(rv.rating || 5)}</span>
                      </div>
                      {rv.title && <div className="fw-semibold small mt-1">{rv.title}</div>}
                      <p className="small text-secondary mb-0 mt-1">{rv.content}</p>
                    </div>
                  ))}
                </div>
              ) : (
                <div className="dd-review-empty">
                  {icon('chat-square-text')}
                  <div>
                    <strong>Share your travel experience</strong>
                    <p>Visited {spot.name}? Leave your feedback to help fellow travelers plan their trip.</p>
                  </div>
                </div>
              )}
            </section>
          </div>

          <aside className="dd-booking-card" aria-label="Booking information">
            <div className="dd-booking-price">
              <small>{primaryTour ? 'Recommended Guided Package' : 'Admission Info'}</small>
              <strong>{primaryTour ? money(primaryTour.Price) : (spot.ticketPriceInfo || 'Free entry')}</strong>
              <span>{primaryTour ? primaryTour.TourName : `Explore ${spot.name}`}</span>
            </div>

            <div className="dd-booking-tabs" role="tablist" aria-label="Booking options">
              <button
                type="button"
                role="tab"
                aria-selected={tab === 'book'}
                className={tab === 'book' ? 'active' : ''}
                onClick={() => { setTab('book'); setNotice(''); }}
              >
                {icon('calendar2-check')} Book Tour
              </button>
              <button
                type="button"
                role="tab"
                aria-selected={tab === 'inquiry'}
                className={tab === 'inquiry' ? 'active' : ''}
                onClick={() => { setTab('inquiry'); setNotice(''); }}
              >
                {icon('chat-left-dots')} Inquiry
              </button>
            </div>

            {tab === 'book' ? (
              <form className="dd-booking-form" onSubmit={handleBookTour}>
                <label className="dd-field-label" htmlFor="dd-date">Preferred Travel Date</label>
                <input
                  id="dd-date"
                  className="dd-date-input"
                  type="date"
                  value={date}
                  onChange={(e) => setDate(e.target.value)}
                  min={new Date().toISOString().slice(0, 10)}
                  required
                />

                <div className="dd-counter-row">
                  <div>
                    <strong>Guests</strong>
                    <small>Number of travelers</small>
                  </div>
                  <div className="dd-counter">
                    <button type="button" disabled={adults <= 1} onClick={() => setAdults((x) => Math.max(1, x - 1))}>−</button>
                    <span>{adults}</span>
                    <button type="button" onClick={() => setAdults((x) => x + 1)}>+</button>
                  </div>
                </div>

                {primaryTour && (
                  <div className="dd-price-summary">
                    <div>
                      <span>{primaryTour.TourName} × {adults}</span>
                      <strong>{money(primaryTour.Price * adults)}</strong>
                    </div>
                  </div>
                )}

                <button type="submit" className="dd-submit-btn">
                  Proceed to Booking {icon('arrow-right')}
                </button>
              </form>
            ) : (
              <form className="dd-booking-form" onSubmit={handleSendInquiry}>
                <label className="dd-field-label" htmlFor="dd-name">Your name</label>
                <input
                  id="dd-name"
                  className="dd-text-input"
                  required
                  placeholder="Full name"
                  value={inqName}
                  onChange={(e) => setInqName(e.target.value)}
                />
                <label className="dd-field-label" htmlFor="dd-email">Email</label>
                <input
                  id="dd-email"
                  className="dd-text-input"
                  type="email"
                  required
                  placeholder="you@example.com"
                  value={inqEmail}
                  onChange={(e) => setInqEmail(e.target.value)}
                />
                <label className="dd-field-label" htmlFor="dd-message">Message</label>
                <textarea
                  id="dd-message"
                  className="dd-text-input"
                  rows="4"
                  required
                  placeholder={`Ask about ${spot.name}...`}
                  value={inqMessage}
                  onChange={(e) => setInqMessage(e.target.value)}
                />
                <button type="submit" className="dd-submit-btn" disabled={sendingInq}>
                  {sendingInq ? 'Sending...' : 'Send inquiry'} {icon('arrow-right')}
                </button>
              </form>
            )}
            {notice && <p className="dd-notice" role="status">{notice}</p>}
          </aside>
        </div>

        <div className="mt-4">
          <RecommendedExperiences
            badgeText="MOST VISITED NEARBY"
            title="Popular Tours & Stays Nearby"
            subtitle="Top-rated journeys and accommodations around this destination."
            count={3}
            excludeKey={`SPOT_${id}`}
          />
        </div>
      </div>

      {galleryOpen && (
        <div className="dd-lightbox" role="dialog" aria-modal="true" aria-label="Destination photo viewer" onClick={() => setGalleryOpen(false)}>
          <div className="dd-lightbox-inner" onClick={(e) => e.stopPropagation()}>
            <button className="dd-lightbox-close" type="button" onClick={() => setGalleryOpen(false)} aria-label="Close gallery">×</button>
            <img
              src={gallery[activePhoto]}
              onError={(e) => { e.currentTarget.onerror = null; e.currentTarget.src = FALLBACK_IMAGES[activePhoto % FALLBACK_IMAGES.length]; }}
              alt={`${spot.name} photo ${activePhoto + 1}`}
            />
            <div className="dd-lightbox-controls">
              <button type="button" onClick={() => setActivePhoto((x) => (x + gallery.length - 1) % gallery.length)} aria-label="Previous photo">←</button>
              <span>{activePhoto + 1} / {gallery.length}</span>
              <button type="button" onClick={() => setActivePhoto((x) => (x + 1) % gallery.length)} aria-label="Next photo">→</button>
            </div>
          </div>
        </div>
      )}
    </main>
  );
}
