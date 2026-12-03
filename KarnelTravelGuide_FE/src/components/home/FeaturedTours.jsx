import { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import { tourService, money } from '../../services/tourService.js';
import { tours as fallbackTours } from './HomeData';

export default function FeaturedTours() {
  const [tours, setTours] = useState([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    let alive = true;
    tourService.list()
      .then((items) => {
        if (!alive) return;
        const list = Array.isArray(items) ? items : [];
        if (list.length > 0) {
          setTours(list.filter(t => t.status === 'active').slice(0, 3));
        }
      })
      .catch(() => {})
      .finally(() => {
        if (alive) setLoading(false);
      });

    return () => { alive = false; };
  }, []);

  const displayList = tours.length > 0 ? tours : fallbackTours;

  return (
    <section className="home-section" aria-labelledby="home-tours-title">
      <div className="container">
        <div className="home-section-heading home-heading-row">
          <div>
            <span className="home-eyebrow">PREMIUM EXPERIENCES</span>
            <h2 id="home-tours-title">Curated Tour Packages</h2>
            <p>All-inclusive journeys featuring luxury hotels, transfers, and thoughtful itineraries.</p>
          </div>
          <Link className="home-text-link" to="/tours">
            Explore all tours <i className="bi bi-arrow-up-right" />
          </Link>
        </div>

        <div className="home-tour-grid">
          {displayList.map((t) => {
            const tourId = t.id || t.TourId;
            const title = t.title || t.TourName || t.name;
            const destination = t.destination || t.location || 'Vietnam';
            const duration = t.DurationLabel || (t.duration ? `${t.duration} ${t.duration === 1 ? 'day' : 'days'}` : 'Package');
            const price = t.price || 159;
            const image = t.image || t.ImageUrl || 'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?auto=format&fit=crop&w=800&q=80';

            const hotelService = t.includedServicesList?.find(s => s.serviceRole === 'ACCOMMODATION' || s.providerName);
            const transportService = t.includedServicesList?.find(s => s.serviceRole === 'TRANSPORT' || s.vehicleName);

            return (
              <article className="home-tour-card" key={tourId}>
                <Link to={`/tours/${tourId}`} className="home-tour-image" aria-label={`View details for ${title}`}>
                  <img
                    src={image}
                    alt={title}
                    loading="lazy"
                    onError={(e) => {
                      e.currentTarget.onerror = null;
                      e.currentTarget.src = 'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?auto=format&fit=crop&w=800&q=80';
                    }}
                  />
                  <span className="home-tour-tag">
                    <i className="bi bi-clock-fill me-1" /> {duration}
                  </span>
                </Link>

                <div className="home-tour-body">
                  <span className="home-tour-location">
                    <i className="bi bi-geo-alt-fill text-danger me-1" /> {destination}
                  </span>
                  <h3>
                    <Link to={`/tours/${tourId}`}>{title}</Link>
                  </h3>

                  {(hotelService || transportService) && (
                    <div className="d-flex flex-wrap gap-1 my-2">
                      {hotelService && (
                        <span className="badge bg-light text-primary border" style={{ fontSize: '0.72rem' }}>
                          <i className="bi bi-building me-1"></i>
                          {hotelService.providerName ? `${hotelService.providerName.slice(0, 18)}...` : '4-5* Hotel'}
                        </span>
                      )}
                      {transportService && (
                        <span className="badge bg-light text-success border" style={{ fontSize: '0.72rem' }}>
                          <i className="bi bi-bus-front me-1"></i>
                          {transportService.vehicleName || 'Transfer shuttle'}
                        </span>
                      )}
                    </div>
                  )}

                  <div className="home-tour-bottom">
                    <div>
                      <small className="text-muted d-block" style={{ fontSize: '0.75rem' }}>From</small>
                      <strong className="text-primary fs-5">{money(price)}</strong>
                    </div>
                    <Link
                      to={`/tours/${tourId}`}
                      className="btn btn-sm btn-outline-primary rounded-pill px-3"
                      aria-label={`View details for ${title}`}
                    >
                      Details <i className="bi bi-arrow-right ms-1" />
                    </Link>
                  </div>
                </div>
              </article>
            );
          })}
        </div>
      </div>
    </section>
  );
}
