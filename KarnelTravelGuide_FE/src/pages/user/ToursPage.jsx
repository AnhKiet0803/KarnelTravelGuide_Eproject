import { useEffect, useMemo, useState } from 'react';
import { Link, useSearchParams } from 'react-router-dom';
import { tourService, money } from '../../services/tourService';
import { filterUpcomingDepartures } from '../../utils/dateFilters';
import Pagination from '../../components/Pagination.jsx';
import '../../styles/tours.css';

const PAGE_SIZE = 10;

export default function ToursPage() {
    const [searchParams] = useSearchParams();
    const [tours, setTours] = useState([]);
    const [query, setQuery] = useState(searchParams.get('search') || searchParams.get('q') || '');
    const [destination, setDestination] = useState(searchParams.get('destination') || '');
    const [maxPrice, setMaxPrice] = useState('');
    const [sort, setSort] = useState('recommended');
    const [page, setPage] = useState(1);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState('');

    useEffect(() => {
        const q = searchParams.get('search') || searchParams.get('q') || '';
        if (q) setQuery(q);
    }, [searchParams]);

    useEffect(() => {
        let alive = true;
        async function load() {
            try {
                const items = await tourService.list();
                if (alive) {
                    setTours(Array.isArray(items) ? items : []);
                    setError('');
                }
            } catch (e) {
                if (alive) setError(e?.message || 'Unable to load tours.');
            } finally {
                if (alive) setLoading(false);
            }
        }
        load();
        window.addEventListener('karnel-tours-updated', load);
        window.addEventListener('focus', load);
        return () => {
            alive = false;
            window.removeEventListener('karnel-tours-updated', load);
            window.removeEventListener('focus', load);
        };
    }, []);

    const destinations = useMemo(() => {
        return [...new Set(tours.filter(t => t.status === 'active').map(t => t.destination).filter(Boolean))].sort();
    }, [tours]);

    const filtered = useMemo(() => {
        const q = query.trim().toLocaleLowerCase();
        const items = tours.filter(t => {
            const rawDeps = Array.isArray(t.departures) ? t.departures : [];
            const hasNoUpcoming = rawDeps.length > 0 && filterUpcomingDepartures(rawDeps).length === 0;
            if (hasNoUpcoming) return false;
            return (
                t.status === 'active' &&
                `${t.title || ''} ${t.destination || ''} ${t.departure || ''} ${t.description || ''} ${t.code || ''}`.toLocaleLowerCase().includes(q) &&
                (!destination || t.destination === destination) &&
                (maxPrice === '' || (Number(maxPrice) >= 0 && Number(t.price) <= Number(maxPrice)))
            );
        });
        if (sort === 'low') items.sort((a, b) => Number(a.price) - Number(b.price));
        if (sort === 'high') items.sort((a, b) => Number(b.price) - Number(a.price));
        if (sort === 'az') items.sort((a, b) => String(a.title).localeCompare(String(b.title)));
        if (sort === 'za') items.sort((a, b) => String(b.title).localeCompare(String(a.title)));
        return items;
    }, [tours, query, destination, maxPrice, sort]);

    useEffect(() => {
        setPage(1);
    }, [query, destination, maxPrice, sort]);

    const paginatedTours = useMemo(() => {
        const start = (page - 1) * PAGE_SIZE;
        return filtered.slice(start, start + PAGE_SIZE);
    }, [filtered, page]);

    const reset = () => {
        setQuery('');
        setDestination('');
        setMaxPrice('');
        setSort('recommended');
        setPage(1);
    };
    const hasFilters = Boolean(query || destination || maxPrice || sort !== 'recommended');

    return (
        <main className="kt-tour-page">
            <section className="kt-tour-hero">
                <div className="kt-tour-container kt-tour-hero-content">
                    <div className="kt-tour-breadcrumb">
                        <Link to="/">Home</Link>
                        <span>/</span> Tours
                    </div>
                    <span className="kt-tour-kicker">KARNEL TRAVELS · ALL-INCLUSIVE TOURS</span>
                    <h1>Curated Tour Packages Across Vietnam</h1>
                    <p>Discover Vietnam's breathtaking landscapes with premium hotel stays, dedicated transport, and expert guides.</p>
                </div>
            </section>

            <div className="kt-tour-container kt-tour-main">
                <section className="kt-tour-search" aria-label="Filter tours">
                    <div className="kt-tour-search-grid">
                        <label className="kt-tour-field kt-tour-keyword">
                            <span><i className="bi bi-search" /> Tour or destination name</span>
                            <input
                                type="search"
                                placeholder="Search by tour title, code, or city..."
                                value={query}
                                onChange={e => setQuery(e.target.value)}
                            />
                        </label>
                        <label className="kt-tour-field">
                            <span><i className="bi bi-geo-alt" /> Destination</span>
                            <select value={destination} onChange={e => setDestination(e.target.value)}>
                                <option value="">All destinations</option>
                                {destinations.map(d => <option key={d} value={d}>{d}</option>)}
                            </select>
                        </label>
                        <label className="kt-tour-field">
                            <span><i className="bi bi-wallet2" /> Max budget (USD)</span>
                            <input
                                type="number"
                                min="0"
                                placeholder="Any budget"
                                value={maxPrice}
                                onChange={e => setMaxPrice(e.target.value)}
                            />
                        </label>
                        <label className="kt-tour-field">
                            <span><i className="bi bi-sort-down" /> Sort by</span>
                            <select value={sort} onChange={e => setSort(e.target.value)}>
                                <option value="recommended">Recommended</option>
                                <option value="low">Price: Low to High</option>
                                <option value="high">Price: High to Low</option>
                                <option value="az">Name A–Z</option>
                                <option value="za">Name Z–A</option>
                            </select>
                        </label>
                        <button
                            className="kt-tour-reset"
                            type="button"
                            onClick={reset}
                            title="Reset filters"
                            aria-label="Reset filters"
                            disabled={!hasFilters}
                        >
                            <i className="bi bi-arrow-counterclockwise" /><span>Reset</span>
                        </button>
                    </div>
                </section>

                <section className="kt-tour-results">
                    <header className="kt-tour-results-head">
                        <div>
                            <span className="kt-tour-kicker-dark">EXPLORE OPTIONS</span>
                            <h2>Available Tour Packages</h2>
                            <p>Showing {paginatedTours.length} of {filtered.length} tours</p>
                        </div>
                        <span className="kt-tour-count">{filtered.length} results</span>
                    </header>

                    {error && <p className="kt-tour-error" role="alert">{error}</p>}
                    {loading ? (
                        <div className="kt-tour-empty">Loading tour packages...</div>
                    ) : (
                        <>
                            <div className="kt-tour-grid">
                                {paginatedTours.map(t => {
                                    const hotelService = t.includedServicesList?.find(s => s.serviceRole === 'ACCOMMODATION' || s.providerName);
                                    const transportService = t.includedServicesList?.find(s => s.serviceRole === 'TRANSPORT' || s.vehicleName);

                                    return (
                                        <article className="kt-tour-card" key={t.id}>
                                            <Link to={`/tours/${t.id}`} className="kt-tour-card-image" aria-label={`View details of ${t.title}`}>
                                                {t.image ? (
                                                    <img src={t.image} alt={t.title} loading="lazy" />
                                                ) : (
                                                    <div className="kt-tour-no-image">Tour preview</div>
                                                )}
                                                <span className="kt-tour-image-arrow">
                                                    <i className="bi bi-arrow-up-right" />
                                                </span>
                                            </Link>
                                            <div className="kt-tour-card-body">
                                                <small className="kt-tour-card-meta">
                                                    <i className="bi bi-geo-alt-fill text-danger" /> {t.destination || 'Destination'}
                                                    <span>·</span>
                                                    <i className="bi bi-clock-fill text-warning" /> {t.DurationLabel || `${t.duration} days`}
                                                </small>
                                                <h3>
                                                    <Link to={`/tours/${t.id}`}>{t.title}</Link>
                                                </h3>
                                                <p>{t.shortIntro || t.description || 'All-inclusive journey curated by Karnel Travels.'}</p>

                                                {(hotelService || transportService) && (
                                                    <div className="d-flex flex-wrap gap-1 mb-3">
                                                        {hotelService && (
                                                            <span className="badge bg-light text-primary border" style={{ fontSize: '0.72rem' }}>
                                                                <i className="bi bi-building me-1"></i>
                                                                {hotelService.providerName ? `${hotelService.providerName.slice(0, 22)}...` : '4–5* Hotel'}
                                                            </span>
                                                        )}
                                                        {transportService && (
                                                            <span className="badge bg-light text-success border" style={{ fontSize: '0.72rem' }}>
                                                                <i className="bi bi-bus-front me-1"></i>
                                                                {transportService.vehicleName || 'Transfer fleet'}
                                                            </span>
                                                        )}
                                                    </div>
                                                )}

                                                <div className="kt-tour-card-footer">
                                                    <div>
                                                        <span>From</span>
                                                        <strong>{money(t.price)}</strong>
                                                    </div>
                                                    <Link className="kt-tour-button" to={`/tours/${t.id}`}>
                                                        View details <i className="bi bi-arrow-right" />
                                                    </Link>
                                                </div>
                                            </div>
                                        </article>
                                    );
                                })}
                            </div>

                            {!filtered.length && !error && (
                                <div className="kt-tour-empty">
                                    <i className="bi bi-search" />
                                    <h3>No tours found</h3>
                                    <p>Try searching with another keyword, destination, or budget range.</p>
                                    <button type="button" onClick={reset}>Clear filters</button>
                                </div>
                            )}

                            {filtered.length > PAGE_SIZE && (
                                <div className="mt-4">
                                    <Pagination
                                        page={page}
                                        pageSize={PAGE_SIZE}
                                        total={filtered.length}
                                        onChange={setPage}
                                    />
                                </div>
                            )}
                        </>
                    )}
                </section>
            </div>
        </main>
    );
}
