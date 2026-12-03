import { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import { getRecommendations } from '../api/aiApi.js';
import { getRecentlyViewed } from '../utils/recentlyViewed.js';

const FALLBACK_IMAGE =
  'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?auto=format&fit=crop&w=800&q=80';

export default function RecommendedExperiences({
  badgeText = "TRAVELERS' FAVORITES",
  title = 'Most Popular Experiences',
  subtitle = 'Top-booked tours, luxury resorts, and destinations loved by Karnel travelers.',
  count = 6,
  excludeKey = null,
}) {
  const [data, setData] = useState(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    let cancelled = false;
    setLoading(true);

    getRecommendations(getRecentlyViewed(), count + (excludeKey ? 1 : 0))
      .then((res) => {
        if (!cancelled) setData(res);
      })
      .catch(() => {
        if (!cancelled) setData(null);
      })
      .finally(() => {
        if (!cancelled) setLoading(false);
      });

    return () => {
      cancelled = true;
    };
  }, [count, excludeKey]);

  if (loading) {
    return (
      <section className="py-5" aria-busy="true">
        <div className="container">
          <div className="d-flex align-items-center justify-content-between mb-4">
            <div>
              <span
                className="badge rounded-pill px-3 py-1 mb-2"
                style={{
                  background: 'linear-gradient(135deg, #0d9488, #0284c7)',
                  color: '#fff',
                  fontSize: '0.75rem',
                  letterSpacing: '0.04em',
                }}
              >
                {badgeText}
              </span>
              <h2 className="h3 fw-bold mb-1">{title}</h2>
              <p className="text-muted mb-0">{subtitle}</p>
            </div>
          </div>
          <div className="row g-4">
            {Array.from({ length: Math.min(count, 3) }).map((_, i) => (
              <div key={i} className="col-12 col-md-6 col-lg-4">
                <div
                  className="rounded-4 border bg-light placeholder-glow"
                  style={{ height: 340 }}
                />
              </div>
            ))}
          </div>
        </div>
      </section>
    );
  }

  const items = (data?.items ?? [])
    .filter((i) => !excludeKey || i.key !== excludeKey)
    .slice(0, count);

  if (items.length === 0) return null;

  return (
    <section className="py-5" style={{ background: '#f8fafc' }}>
      <div className="container">
        <div className="d-flex flex-wrap align-items-end justify-content-between gap-3 mb-4">
          <div>
            <span
              className="badge rounded-pill px-3 py-1 mb-2"
              style={{
                background: 'linear-gradient(135deg, #0d9488, #0284c7)',
                color: '#fff',
                fontSize: '0.75rem',
                letterSpacing: '0.04em',
              }}
            >
              <i className="bi bi-fire me-1" />
              {badgeText}
            </span>
            <h2 className="h3 fw-bold mb-1" style={{ color: '#0f172a' }}>
              {title}
            </h2>
            <p className="text-muted mb-0">{subtitle}</p>
          </div>
          <Link
            to="/search"
            className="home-text-link"
          >
            Explore all services <i className="bi bi-arrow-up-right" />
          </Link>
        </div>

        <div className="row g-4">
          {items.map((item) => {
            const detailUrl =
              item.actionUrl ||
              (item.itemType === 'TOUR'
                ? `/tours/${item.itemId}`
                : item.itemType === 'SPOT'
                ? `/destinations/${item.itemId}`
                : `/services/${item.itemId}`);

            return (
              <div key={item.key} className="col-12 col-md-6 col-lg-4">
                <article
                  className="card h-100 border-0 shadow-sm rounded-4 overflow-hidden"
                  style={{ transition: 'transform 0.2s ease, box-shadow 0.2s ease' }}
                >
                  <Link
                    to={detailUrl}
                    className="position-relative d-block overflow-hidden"
                    style={{ height: 200 }}
                  >
                    <img
                      src={item.imageUrl || FALLBACK_IMAGE}
                      alt={item.name}
                      className="w-100 h-100"
                      style={{ objectFit: 'cover' }}
                      loading="lazy"
                      onError={(e) => {
                        e.currentTarget.onerror = null;
                        e.currentTarget.src = FALLBACK_IMAGE;
                      }}
                    />
                    <span
                      className="position-absolute top-0 start-0 m-3 badge rounded-pill"
                      style={{
                        background: 'rgba(15, 23, 42, 0.78)',
                        backdropFilter: 'blur(4px)',
                        color: '#fff',
                        fontSize: '0.72rem',
                      }}
                    >
                      {item.categoryLabel || item.itemType}
                    </span>
                  </Link>

                  <div className="card-body d-flex flex-column p-3">
                    <div className="small text-muted mb-1">
                      <i className="bi bi-geo-alt-fill text-danger me-1" />
                      {item.locationName || 'Vietnam'}
                    </div>

                    <h3 className="h6 fw-bold mb-2">
                      <Link
                        to={detailUrl}
                        className="text-decoration-none text-dark"
                      >
                        {item.name}
                      </Link>
                    </h3>

                    {item.reason && (
                      <div
                        className="p-2 rounded-3 mb-3 small"
                        style={{
                          background: '#f0fdfa',
                          color: '#0f766e',
                          border: '1px solid #ccfbf1',
                          fontSize: '0.8rem',
                        }}
                      >
                        <i className="bi bi-people-fill me-1" />
                        {item.reason}
                      </div>
                    )}

                    <div className="mt-auto pt-2 border-top d-flex align-items-center justify-content-between">
                      <div>
                        {item.priceUsd > 0 ? (
                          <>
                            <span className="text-muted small d-block" style={{ fontSize: '0.72rem' }}>
                              From
                            </span>
                            <span className="fw-bold text-primary">
                              ${Number(item.priceUsd).toFixed(0)} USD
                            </span>
                          </>
                        ) : (
                          <span className="text-success small fw-semibold">
                            Popular Destination
                          </span>
                        )}
                      </div>

                      <Link
                        to={detailUrl}
                        className="btn btn-sm btn-primary rounded-pill px-3"
                      >
                        Explore
                      </Link>
                    </div>
                  </div>
                </article>
              </div>
            );
          })}
        </div>
      </div>
    </section>
  );
}
