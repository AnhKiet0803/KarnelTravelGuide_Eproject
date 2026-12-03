import { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import { getFeaturedSpots, getSpots } from '../../api/spotsApi.js';
import { destinations as fallbackDestinations } from './HomeData';

export default function DestinationsSection() {
  const [spots, setSpots] = useState([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    let alive = true;
    getFeaturedSpots()
      .then((data) => {
        if (!alive) return;
        const list = Array.isArray(data) ? data : (data?.items || []);
        if (list.length > 0) {
          setSpots(list.slice(0, 6));
        } else {
          return getSpots({ pageSize: 6 });
        }
      })
      .then((fallbackData) => {
        if (!alive || !fallbackData) return;
        const list = Array.isArray(fallbackData) ? fallbackData : (fallbackData?.items || []);
        if (list.length > 0) {
          setSpots(list.slice(0, 6));
        }
      })
      .catch(() => {})
      .finally(() => {
        if (alive) setLoading(false);
      });

    return () => { alive = false; };
  }, []);

  const displayList = spots.length > 0
    ? spots.map((s) => ({
        id: s.spotId || s.SpotId,
        name: s.spotName || s.SpotName,
        country: s.locationName || s.LocationName || 'Vietnam',
        description: s.shortSummary || s.ShortSummary || s.description || 'Stunning natural landscapes and unique cultural heritage.',
        image: s.thumbnailUrl || s.ThumbnailUrl || 'https://images.unsplash.com/photo-1528127269322-539801943592?auto=format&fit=crop&w=800&q=80',
      }))
    : fallbackDestinations.map(d => ({
        id: d.id,
        name: d.name,
        country: d.country,
        description: d.description,
        image: d.image,
      }));

  return (
    <section className="home-section home-soft" aria-labelledby="home-destinations-title">
      <div className="container">
        <div className="home-section-heading home-heading-row">
          <div>
            <span className="home-eyebrow">63 PROVINCES TRAVEL GUIDE</span>
            <h2 id="home-destinations-title">Top Destinations in Vietnam</h2>
            <p>Explore over 315 magnificent sights with detailed guides on culture and admission tickets.</p>
          </div>
          <Link className="home-text-link" to="/destinations">
            View all destinations <i className="bi bi-arrow-up-right" />
          </Link>
        </div>

        <div className="home-destination-grid">
          {displayList.map((d) => (
            <Link
              className="home-destination-card"
              key={d.id}
              to={`/destinations/${d.id}`}
              aria-label={`Explore ${d.name}`}
            >
              <img
                src={d.image}
                alt={d.name}
                loading="lazy"
                onError={(e) => {
                  e.currentTarget.onerror = null;
                  e.currentTarget.src = 'https://images.unsplash.com/photo-1528127269322-539801943592?auto=format&fit=crop&w=800&q=80';
                }}
              />
              <div className="home-image-shade" />
              <div className="home-destination-info">
                <span><i className="bi bi-geo-alt-fill me-1 text-danger"></i>{d.country}</span>
                <h3>{d.name}</h3>
                <p>{d.description}</p>
              </div>
              <span className="home-image-arrow">
                <i className="bi bi-arrow-up-right" />
              </span>
            </Link>
          ))}
        </div>
      </div>
    </section>
  );
}
