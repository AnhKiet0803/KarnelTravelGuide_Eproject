import { Link } from 'react-router-dom';
import '../styles/AboutPage.css';

const STATS = [
  {
    icon: 'bi-geo-alt-fill',
    number: '50+',
    label: 'Destinations',
    subtext: 'Across Vietnam & Southeast Asia',
  },
  {
    icon: 'bi-people-fill',
    number: '15,000+',
    label: 'Happy Travelers',
    subtext: 'Guided with passion & care',
  },
  {
    icon: 'bi-box-seam-fill',
    number: '250+',
    label: 'Tours & Accommodations',
    subtext: 'Fully verified partner networks',
  },
  {
    icon: 'bi-star-fill',
    number: '99.2%',
    label: 'Satisfaction Rate',
    subtext: 'Consistently 5-star reviewed',
  },
];

const SERVICES = [
  {
    icon: 'bi-compass',
    tag: 'Tours',
    title: 'Sightseeing Tours & Combos',
    desc: 'All-inclusive day trips and multi-day packages to iconic attractions with knowledgeable local guides, transparent schedules, and exclusive group deals.',
    features: ['Curated itineraries & expert guides', 'Flexible cancellation policies', 'Best price guarantee'],
    linkText: 'Browse Tour Packages',
    linkTo: '/tours',
  },
  {
    icon: 'bi-bus-front',
    tag: 'Transit',
    title: 'Intercity Transport',
    desc: 'Comfortable VIP limousines, modern sleeper coaches, and private transfers connecting major tourist hubs with real-time seat availability and clear pick-up points.',
    features: ['Modern air-conditioned fleet', 'Real-time booking & seat selection', 'Direct hotel & airport pick-up'],
    linkText: 'Check Bus Schedules',
    linkTo: '/transport',
  },
  {
    icon: 'bi-building',
    tag: 'Stay',
    title: 'Hotels & Boutique Stays',
    desc: 'Carefully vetted hotels, ranging from stylish budget options to upscale 5-star properties, filterable by location, amenities, and authentic guest feedback.',
    features: ['Central and scenic locations', 'Transparent room rates', 'Free breakfast & flexible check-in'],
    linkText: 'Discover Hotels',
    linkTo: '/hotels',
  },
  {
    icon: 'bi-tree',
    tag: 'Retreat',
    title: 'Luxury Resorts & Eco-Lodges',
    desc: 'Idyllic beachfront resorts and secluded highland retreats designed for travelers seeking relaxation, spa amenities, and immersive natural surroundings.',
    features: ['Beachfront & mountain views', 'Premium wellness & spa packages', 'Family-friendly suites'],
    linkText: 'Explore Resorts',
    linkTo: '/resorts',
  },
  {
    icon: 'bi-cup-hot',
    tag: 'Dining',
    title: 'Dining & Food Trails',
    desc: 'Authentic culinary discoveries highlighting regional flavors, verified hygienic ratings, and must-try specialties recommended by passionate locals.',
    features: ['Signature regional dishes', 'Verified local establishments', 'Culinary tour recommendations'],
    linkText: 'Find Restaurants',
    linkTo: '/restaurants',
  },
];

const CORE_VALUES = [
  {
    icon: 'bi-cash-coin',
    title: 'Transparent Pricing',
    text: 'Zero hidden booking fees or unexpected surcharges. What you see is exactly what you pay, with honest details upfront.',
  },
  {
    icon: 'bi-shield-check',
    title: 'Verified Quality',
    text: 'Every transport carrier, hotel property, and local tour guide in our network is personally evaluated and vetted for safety and quality.',
  },
  {
    icon: 'bi-lightning-charge',
    title: 'Seamless Booking',
    text: 'An intuitive platform that lets you search, compare, and reserve all aspects of your journey in just a few straightforward clicks.',
  },
  {
    icon: 'bi-headset',
    title: 'Dedicated 24/7 Support',
    text: 'Our travel assistance team is always within reach before, during, and after your trip to handle changes and provide immediate help.',
  },
];

export default function AboutPage() {
  return (
    <main className="about-page">
      {/* 1. HERO SECTION */}
      <section className="about-hero" aria-labelledby="about-hero-title">
        <div className="about-container">
          <div className="about-hero-content">
            <span className="about-hero-pill">
              <i className="bi bi-patch-check-fill" aria-hidden="true" />
              Trusted Travel Companion Since 2018
            </span>

            <h1 id="about-hero-title">
              Crafting Extraordinary Journeys &amp; <span className="gradient-text">Lifelong Memories</span>
            </h1>

            <p className="about-hero-sub">
              Karnel Travel Guide bridges the gap between discerning travelers and remarkable destinations.
              We provide an integrated platform for curated tours, reliable intercity transport,
              exceptional accommodations, and authentic local experiences.
            </p>

            <div className="about-hero-badges">
              <span className="about-hero-badge">
                <i className="bi bi-award-fill" aria-hidden="true" />
                Premier Service Standards
              </span>
              <span className="about-hero-badge">
                <i className="bi bi-geo-alt-fill" aria-hidden="true" />
                50+ Handpicked Regions
              </span>
              <span className="about-hero-badge">
                <i className="bi bi-clock-history" aria-hidden="true" />
                Instant Order Confirmation
              </span>
            </div>
          </div>
        </div>
      </section>

      {/* 2. STATS STRIP */}
      <div className="about-stats-wrap">
        <div className="about-container">
          <div className="about-stats-card">
            {STATS.map((stat) => (
              <div key={stat.label} className="about-stat-item">
                <div className="about-stat-icon">
                  <i className={`bi ${stat.icon}`} aria-hidden="true" />
                </div>
                <span className="about-stat-number">{stat.number}</span>
                <span className="about-stat-label">{stat.label}</span>
                <span className="about-stat-subtext">{stat.subtext}</span>
              </div>
            ))}
          </div>
        </div>
      </div>

      {/* 3. OUR STORY & MISSION */}
      <section className="about-story-section" aria-labelledby="about-story-title">
        <div className="about-container">
          <div className="about-story-grid">
            <div className="about-story-text">
              <span className="about-eyebrow">
                <i className="bi bi-book-half" aria-hidden="true" />
                Our Story &amp; Mission
              </span>
              <h2 id="about-story-title">Connecting Travelers with the Authentic Heart of Every Destination</h2>
              <p>
                Founded with a passion for genuine exploration, Karnel Travels began with a clear mission:
                to remove the confusion, fragmented bookings, and unpredictable costs that often accompany travel planning.
              </p>
              <p>
                Whether you are exploring the limestone karsts of Ha Long Bay, wandering through the lantern-lit
                alleys of Hoi An, or embarking on a long-distance coastal bus trip, our platform ensures every
                itinerary detail is simple, transparent, and dependable.
              </p>

              <div className="about-mission-quote">
                <i className="bi bi-quote quote-icon" aria-hidden="true" />
                <blockquote>
                  &ldquo;To empower every traveler to explore freely, comfortably, and authentically through
                  verified travel services, transparent pricing, and heartfelt hospitality.&rdquo;
                </blockquote>
                <cite>— Karnel Travel Guide Mission Statement</cite>
              </div>

              <div className="about-story-highlights">
                <div className="about-highlight-box">
                  <i className="bi bi-check-circle-fill" aria-hidden="true" />
                  <div>
                    <h4>All-in-One Platform</h4>
                    <p>Combine tours, transit, and stays in a single seamless itinerary.</p>
                  </div>
                </div>
                <div className="about-highlight-box">
                  <i className="bi bi-check-circle-fill" aria-hidden="true" />
                  <div>
                    <h4>Local Expertise</h4>
                    <p>Direct partnerships with trusted local guides and operators.</p>
                  </div>
                </div>
              </div>
            </div>

            <div className="about-story-visual">
              <div className="about-image-collage">
                <img
                  src="/images/destinations/halong/main.jpg"
                  alt="Scenic view of Ha Long Bay"
                  className="about-collage-main"
                  loading="lazy"
                />
                <img
                  src="/images/destinations/hoian/main.jpg"
                  alt="Ancient town of Hoi An"
                  className="about-collage-secondary"
                  loading="lazy"
                />
                <div className="about-floating-badge">
                  <div className="badge-icon">
                    <i className="bi bi-star-fill" aria-hidden="true" />
                  </div>
                  <div className="badge-text">
                    <strong>4.9 / 5.0 Rating</strong>
                    <span>From 2,400+ Verified Guests</span>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* 4. COMPREHENSIVE SERVICES / ECOSYSTEM */}
      <section className="about-services-section" aria-labelledby="about-services-title">
        <div className="about-container">
          <div className="about-section-header">
            <span className="about-eyebrow">
              <i className="bi bi-grid-fill" aria-hidden="true" />
              Comprehensive Services
            </span>
            <h2 id="about-services-title">A Complete Travel Ecosystem Under One Roof</h2>
            <p>
              We bring together all the essential elements of your trip, ensuring consistent quality,
              verified credentials, and hassle-free coordination.
            </p>
          </div>

          <div className="about-services-grid">
            {SERVICES.map((service) => (
              <article key={service.title} className="about-service-card">
                <div className="about-service-icon-wrap">
                  <div className="about-service-icon">
                    <i className={`bi ${service.icon}`} aria-hidden="true" />
                  </div>
                  <span className="about-service-tag">{service.tag}</span>
                </div>

                <h3>{service.title}</h3>
                <p className="service-desc">{service.desc}</p>

                <ul className="about-service-features">
                  {service.features.map((feature) => (
                    <li key={feature}>
                      <i className="bi bi-check2" aria-hidden="true" />
                      <span>{feature}</span>
                    </li>
                  ))}
                </ul>

                <Link to={service.linkTo} className="about-service-link">
                  <span>{service.linkText}</span>
                  <i className="bi bi-arrow-right" aria-hidden="true" />
                </Link>
              </article>
            ))}
          </div>
        </div>
      </section>

      {/* 5. CORE VALUES & WHY CHOOSE US */}
      <section className="about-values-section" aria-labelledby="about-values-title">
        <div className="about-container">
          <div className="about-section-header">
            <span className="about-eyebrow">
              <i className="bi bi-shield-heart-fill" aria-hidden="true" />
              Our Core Principles
            </span>
            <h2 id="about-values-title">Why Travelers Put Their Trust in Karnel</h2>
            <p>
              Every decision we make is guided by four fundamental principles designed to guarantee
              your safety, comfort, and peace of mind.
            </p>
          </div>

          <div className="about-values-grid">
            {CORE_VALUES.map((val) => (
              <div key={val.title} className="about-value-card">
                <div className="about-value-icon">
                  <i className={`bi ${val.icon}`} aria-hidden="true" />
                </div>
                <h3>{val.title}</h3>
                <p>{val.text}</p>
              </div>
            ))}
          </div>
        </div>
      </section>

      {/* 6. SUSTAINABILITY & RESPONSIBLE TOURISM PLEDGE */}
      <section className="about-pledge-section" aria-label="Sustainable Travel Pledge">
        <div className="about-container">
          <div className="about-pledge-box">
            <div className="about-pledge-icon">
              <i className="bi bi-globe-americas" aria-hidden="true" />
            </div>
            <div className="about-pledge-content">
              <h3>Our Commitment to Responsible &amp; Sustainable Tourism</h3>
              <p>
                We believe travel should enrich both the traveler and the local communities we visit.
                Karnel Travels actively supports indigenous artisans, eco-conscious transport operators,
                and heritage preservation initiatives throughout every destination we feature.
              </p>
            </div>
            <div className="about-pledge-action">
              <Link to="/contact" className="pledge-btn">
                <span>Learn How We Help</span>
                <i className="bi bi-arrow-right" aria-hidden="true" />
              </Link>
            </div>
          </div>
        </div>
      </section>

      {/* 7. CALL TO ACTION (CTA) */}
      <section className="about-cta-section" aria-labelledby="about-cta-title">
        <div className="about-container">
          <div className="about-cta-card">
            <span className="about-eyebrow about-eyebrow-light">
              <i className="bi bi-compass-fill" aria-hidden="true" />
              Begin Your Journey
            </span>
            <h2 id="about-cta-title">Ready to Experience Your Next Great Adventure?</h2>
            <p>
              Join thousands of happy travelers who explore smarter, travel deeper,
              and create unforgettable memories with Karnel Travel Guide.
            </p>
            <div className="about-cta-buttons">
              <Link to="/destinations" className="about-btn-primary">
                <span>Explore Destinations</span>
                <i className="bi bi-arrow-right" aria-hidden="true" />
              </Link>
              <Link to="/contact" className="about-btn-secondary">
                <span>Contact Our Specialists</span>
                <i className="bi bi-chat-dots-fill" aria-hidden="true" />
              </Link>
            </div>
          </div>
        </div>
      </section>
    </main>
  );
}
