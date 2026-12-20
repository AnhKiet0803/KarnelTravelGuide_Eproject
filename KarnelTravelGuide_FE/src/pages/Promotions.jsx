import { useEffect, useMemo, useState } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { tourVisuals } from '../data/promotionsDemo';
import { listPromotions, listPromotionTours, listPromotionSchedules, USE_DEMO_PROMOTIONS } from '../data/adminPromotionsStore';
import Pagination from '../components/Pagination.jsx';
import '../styles/Promotions.css';

const PAGE_SIZE = 10;

const currency = (amount) => {
    const val = Number(amount) || 0;
    if (val < 5000) {
        return new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD' }).format(val);
    }
    return new Intl.NumberFormat('en-US').format(val) + ' VND';
};

const shortDate = (value) => {
    const d = new Date(value);
    if (Number.isNaN(d.getTime())) return String(value || '');
    return new Intl.DateTimeFormat('en-GB', {
        day: '2-digit',
        month: 'short',
        year: 'numeric'
    }).format(d);
};

const getStatus = (promotion, now) => {
    if (!promotion.IsActive) return 'inactive';
    if (now < new Date(promotion.StartDate).getTime()) return 'upcoming';
    if (now > new Date(`${String(promotion.EndDate).slice(0, 10)}T23:59:59`).getTime()) return 'expired';
    return 'active';
};

const remaining = (date, now) => {
    const ms = new Date(`${String(date).slice(0, 10)}T23:59:59`).getTime() - now;
    if (ms <= 0) return 'Offer ended';
    const days = Math.floor(ms / 86400000);
    const hours = Math.floor((ms % 86400000) / 3600000);
    const minutes = Math.floor((ms % 3600000) / 60000);
    return `${days}d ${hours}h ${minutes}m left`;
};

const discountLabel = (percent, amount) => {
    if (Number(percent) > 0) return `-${percent}%`;
    if (Number(amount) > 0) return `Save ${currency(amount)}`;
    return 'Special deal';
};

const hasRealDiscount = (offer) => {
    const originalPrice = Number(offer.originalPrice);
    const price = Number(offer.price);
    const hasPriceReduction =
        Number.isFinite(originalPrice) &&
        Number.isFinite(price) &&
        originalPrice > 0 &&
        price >= 0 &&
        price < originalPrice;
    const hasDiscountValue =
        Number(offer.discountPercent) > 0 ||
        Number(offer.discountAmount) > 0;
    const hasPromoCode =
        typeof offer.promoCode === 'string' &&
        offer.promoCode.trim().length > 0;
    return hasPriceReduction || hasDiscountValue || hasPromoCode;
};

export default function Promotions() {
    const navigate = useNavigate();

    const [now, setNow] = useState(Date.now());
    const [category, setCategory] = useState('All');
    const [query, setQuery] = useState('');
    const [sort, setSort] = useState('featured');
    const [showUnavailable, setShowUnavailable] = useState(false);
    const [copied, setCopied] = useState('');
    const [campaigns, setCampaigns] = useState([]);
    const [tourCatalog, setTourCatalog] = useState([]);
    const [scheduleCatalog, setScheduleCatalog] = useState([]);
    const [loadError, setLoadError] = useState('');

    useEffect(() => {
        let alive = true;
        const load = async () => {
            try {
                const [promos, tours, schedules] = await Promise.all([
                    listPromotions(),
                    listPromotionTours(),
                    listPromotionSchedules()
                ]);
                if (alive) {
                    setCampaigns(promos);
                    setTourCatalog(tours);
                    setScheduleCatalog(schedules);
                    setLoadError('');
                }
            } catch (error) {
                if (alive) setLoadError(error.message || 'Unable to load offers.');
            }
        };
        load();
        window.addEventListener('karnel-promotions-changed', load);
        const onStorage = (event) => {
            if (event.key === 'karnel-admin-promotions-demo') load();
        };
        window.addEventListener('storage', onStorage);
        return () => {
            alive = false;
            window.removeEventListener('karnel-promotions-changed', load);
            window.removeEventListener('storage', onStorage);
        };
    }, []);

    useEffect(() => {
        const timer = window.setInterval(() => {
            setNow(Date.now());
        }, 60000);
        return () => window.clearInterval(timer);
    }, []);

    const offers = useMemo(() => {
        const calculate = (price, p) => {
            const base = Number(price);
            if (!Number.isFinite(base) || base <= 0) return null;
            return Math.max(
                0,
                p.DiscountPercent != null
                    ? Math.round(base * (1 - Number(p.DiscountPercent) / 100) * 100) / 100
                    : base - Number(p.DiscountAmount || 0)
            );
        };

        const rows = campaigns.flatMap((p) => {
            if (p.ServiceType === 'transport' && (p.ScheduleIds || []).length > 0) {
                return (p.ScheduleIds || []).flatMap((sid) => {
                    const sc = scheduleCatalog.find((x) => Number(x.ScheduleId) === Number(sid));
                    if (!sc) return [];
                    const price = calculate(sc.TicketPrice, p);
                    if (price == null) return [];
                    return [{
                        id: `transport-${p.PromotionId}-${sid}`,
                        type: sc.Type || 'Bus',
                        scheduleId: sid,
                        detailPath: `/transport?scheduleId=${sid}`,
                        title: `${sc.RouteName} (${sc.VehicleName})`,
                        subtitle: p.Title,
                        description: p.Description || `Transport offer for ${sc.RouteName}. Departure: ${sc.DepartureTime}.`,
                        image: 'https://images.unsplash.com/photo-1570125909232-eb263c188f7e?w=1100&q=85',
                        location: sc.RouteName,
                        provider: 'Karnel Travels',
                        duration: null,
                        originalPrice: Number(sc.TicketPrice),
                        price,
                        discountPercent: p.DiscountPercent,
                        discountAmount: p.DiscountAmount,
                        promoCode: p.PromoCode,
                        startDate: p.StartDate,
                        endDate: p.EndDate,
                        status: getStatus(p, now),
                        isFeatured: false,
                        bookingPath: `/booking?type=Transport&scheduleId=${sc.ScheduleId}&promoCode=${encodeURIComponent(p.PromoCode || '')}`,
                    }];
                });
            }

            // If promotion targets specific tours OR applies to all tours
            const targetTourIds =
                (p.TourIds && p.TourIds.length > 0)
                    ? p.TourIds
                    : tourCatalog.slice(0, 4).map((t) => t.TourId);

            return targetTourIds.flatMap((tid) => {
                const tour = tourCatalog.find((t) => Number(t.TourId) === Number(tid));
                if (!tour) return [];
                const price = calculate(tour.StandardPrice, p);
                if (price == null) return [];
                const visual = tourVisuals?.[tid] || {};
                return [{
                    id: `tour-${p.PromotionId}-${tid}`,
                    type: 'Tour',
                    tourId: tid,
                    detailPath: `/tours/${tid}`,
                    title: tour.TourName,
                    subtitle: p.Title,
                    description: p.Description || tour.ShortIntro || p.Title,
                    image: tour.ThumbnailUrl || visual.image || 'https://images.unsplash.com/photo-1528127269322-539801943592?w=1100&q=85',
                    location: tour.Location || visual.location || 'Vietnam',
                    provider: 'Karnel Travels',
                    duration: tour.Duration,
                    originalPrice: Number(tour.StandardPrice),
                    price,
                    discountPercent: p.DiscountPercent,
                    discountAmount: p.DiscountAmount,
                    promoCode: p.PromoCode,
                    startDate: p.StartDate,
                    endDate: p.EndDate,
                    status: getStatus(p, now),
                    isFeatured: Boolean(tour.IsFeatured),
                    bookingPath: `/booking?type=Tour&tourId=${tid}&tourName=${encodeURIComponent(tour.TourName)}&price=${tour.StandardPrice}&promoCode=${encodeURIComponent(p.PromoCode || '')}`,
                }];
            });
        });

        return rows.filter(hasRealDiscount);
    }, [now, campaigns, tourCatalog, scheduleCatalog]);

    const filtered = useMemo(() => {
        const needle = query.trim().toLocaleLowerCase();

        const list = offers.filter((offer) => {
            const matchCategory =
                category === 'All' ||
                offer.type.toLowerCase().includes(category.toLowerCase());

            const matchQuery = [
                offer.title,
                offer.subtitle,
                offer.location,
                offer.promoCode || ''
            ]
                .join(' ')
                .toLocaleLowerCase()
                .includes(needle);

            if (offer.status === 'expired') return false;

            const matchStatus =
                showUnavailable || offer.status === 'active';

            return matchCategory && matchQuery && matchStatus;
        });

        return list.sort((a, b) => {
            if (sort === 'priceLow') return a.price - b.price;
            if (sort === 'priceHigh') return b.price - a.price;
            if (sort === 'ending') return new Date(a.endDate) - new Date(b.endDate);
            return (
                Number(b.isFeatured) - Number(a.isFeatured) ||
                (b.originalPrice - b.price) - (a.originalPrice - a.price)
            );
        });
    }, [offers, category, query, sort, showUnavailable]);

    const [page, setPage] = useState(1);

    useEffect(() => {
        setPage(1);
    }, [category, query, sort, showUnavailable]);

    const activeCount = offers.filter((offer) => offer.status === 'active').length;

    const openDetails = (offer) => {
        if (offer.detailPath) {
            navigate(offer.detailPath);
        } else if (offer.tourId) {
            navigate(`/tours/${offer.tourId}`);
        } else if (offer.bookingPath) {
            navigate(offer.bookingPath);
        } else {
            navigate('/tours');
        }
    };

    const copyCode = async (code) => {
        if (!code) return;
        try {
            await navigator.clipboard.writeText(code);
            setCopied(code);
        } catch {
            setCopied('');
        }
    };

    return (
        <main className="promo-page">
            <div className="promo-container">
                {/* HERO */}
                <section className="promo-hero">
                    <div className="promo-hero-content">
                        <span className="promo-eyebrow">
                            ✦ KARNEL TRAVELS · SPECIAL OFFERS
                        </span>
                        <h1>
                            Go further. <em>Spend less.</em>
                        </h1>
                        <p>
                            Explore limited-time travel offers, unforgettable tours and great-value journeys.
                        </p>
                        <a className="promo-hero-cta" href="#promo-results">
                            Explore deals
                            <span aria-hidden="true">→</span>
                        </a>
                    </div>

                    <div className="promo-hero-stat">
                        <strong>{activeCount}</strong>
                        <span>Active deals available</span>
                    </div>
                </section>

                {/* INTRO */}
                <div className="promo-intro">
                    <div>
                        <span className="promo-eyebrow">
                            DISCOVER YOUR NEXT ADVENTURE
                        </span>
                        <h2>Offers worth exploring</h2>
                        <p>
                            Discover tour and transportation offers in one place.
                        </p>
                    </div>

                    <span className="promo-demo-pill">
                        {USE_DEMO_PROMOTIONS ? 'Demo promotions' : 'Live promotions'}
                    </span>
                </div>

                {/* FILTERS */}
                <section className="promo-toolbar" aria-label="Filter offers">
                    <div className="promo-categories" role="group" aria-label="Offer category">
                        {['All', 'Tour', 'Bus', 'Limousine'].map((item) => (
                            <button
                                key={item}
                                type="button"
                                className={category === item ? 'active' : ''}
                                onClick={() => setCategory(item)}
                            >
                                {item === 'All' ? 'All offers' : item}
                            </button>
                        ))}
                    </div>

                    <div className="promo-tools">
                        <label className="promo-search">
                            <span aria-hidden="true">⌕</span>
                            <input
                                value={query}
                                onChange={(e) => setQuery(e.target.value)}
                                placeholder="Search offers, codes or destinations"
                                aria-label="Search offers"
                            />
                        </label>

                        <select
                            aria-label="Sort offers"
                            value={sort}
                            onChange={(e) => setSort(e.target.value)}
                        >
                            <option value="featured">Recommended</option>
                            <option value="ending">Ending soon</option>
                            <option value="priceLow">Lowest price</option>
                            <option value="priceHigh">Highest price</option>
                        </select>
                    </div>
                </section>

                {loadError && <p className="promo-empty" role="alert">{loadError}</p>}

                {/* RESULTS HEADER */}
                <div className="promo-results-header" id="promo-results">
                    <div>
                        <h2>Available deals</h2>
                        <p>{filtered.length} offer(s) matching your selection</p>
                    </div>

                    <label className="promo-checkbox">
                        <input
                            type="checkbox"
                            checked={showUnavailable}
                            onChange={(e) => setShowUnavailable(e.target.checked)}
                        />
                        Show upcoming / expired
                    </label>
                </div>

                {/* RESULTS */}
                {filtered.length === 0 ? (
                    <div className="promo-empty">
                        <span>✦</span>
                        <h3>No offers found</h3>
                        <p>There are currently no special offers matching your selection.</p>
                        <button
                            type="button"
                            onClick={() => {
                                setCategory('All');
                                setQuery('');
                                setShowUnavailable(false);
                            }}
                        >
                            Clear filters
                        </button>
                    </div>
                ) : (
                    <div className="promo-grid">
                        {filtered.slice((page - 1) * PAGE_SIZE, page * PAGE_SIZE).map((offer) => {
                            const discounted = offer.price < offer.originalPrice;

                            return (
                                <article className="promo-card" key={offer.id}>
                                    <div className="promo-image-wrap">
                                        {offer.image && (
                                            <img
                                                src={offer.image}
                                                alt={offer.title}
                                                loading="lazy"
                                                onError={(event) => {
                                                    event.currentTarget.style.display = 'none';
                                                }}
                                            />
                                        )}
                                        <span className="promo-type-tag">{offer.type}</span>
                                        {discounted && (
                                            <span className="promo-discount-tag">
                                                {discountLabel(offer.discountPercent, offer.discountAmount)}
                                            </span>
                                        )}
                                    </div>

                                    <div className="promo-card-body">
                                        <div className="promo-card-meta">
                                            <span>⌖ {offer.location || 'Travel experience'}</span>
                                            <span className={`promo-status ${offer.status}`}>
                                                {offer.status === 'active'
                                                    ? '● Active'
                                                    : offer.status === 'upcoming'
                                                    ? '◷ Coming soon'
                                                    : offer.status === 'expired'
                                                    ? 'Expired'
                                                    : 'Inactive'}
                                            </span>
                                        </div>

                                        <h3>{offer.title}</h3>
                                        <p className="promo-card-description">
                                            {offer.description || offer.subtitle}
                                        </p>

                                        {offer.duration && (
                                            <p className="promo-duration">◷ {offer.duration}</p>
                                        )}

                                        <div className="promo-price-row">
                                            <div>
                                                <span className="promo-price-label">From</span>
                                                <strong>{currency(offer.price)}</strong>
                                                {discounted && (
                                                    <del>{currency(offer.originalPrice)}</del>
                                                )}
                                            </div>
                                            {discounted && (
                                                <span className="promo-save">
                                                    Save {currency(offer.originalPrice - offer.price)}
                                                </span>
                                            )}
                                        </div>

                                        {offer.promoCode && (
                                            <div className="promo-code-row">
                                                <span>
                                                    Promo code: <strong>{offer.promoCode}</strong>
                                                </span>
                                                <button
                                                    type="button"
                                                    onClick={() => copyCode(offer.promoCode)}
                                                >
                                                    {copied === offer.promoCode ? 'Copied!' : 'Copy code'}
                                                </button>
                                            </div>
                                        )}

                                        <div className="promo-time">
                                            {offer.status === 'active'
                                                ? `⏳ ${remaining(offer.endDate, now)}`
                                                : offer.status === 'upcoming'
                                                ? `Starts ${shortDate(offer.startDate)}`
                                                : `Ended ${shortDate(offer.endDate)}`}
                                        </div>

                                        <div className="promo-card-actions">
                                            <button
                                                type="button"
                                                className="promo-outline"
                                                onClick={() => openDetails(offer)}
                                            >
                                                View details
                                            </button>
                                            <button
                                                type="button"
                                                className="promo-primary"
                                                disabled={offer.status !== 'active'}
                                                onClick={() => navigate(offer.bookingPath)}
                                            >
                                                Book now →
                                            </button>
                                        </div>
                                    </div>
                                </article>
                            );
                        })}
                    </div>
                )}

                {filtered.length > PAGE_SIZE && (
                    <div className="mt-4 mb-4 d-flex justify-content-center">
                        <Pagination
                            page={page}
                            pageSize={PAGE_SIZE}
                            total={filtered.length}
                            onChange={setPage}
                        />
                    </div>
                )}

                <div className="promo-bottom-link">
                    Want to discover more places?{' '}
                    <Link to="/destinations">Explore destinations →</Link>
                </div>
            </div>
        </main>
    );
}
