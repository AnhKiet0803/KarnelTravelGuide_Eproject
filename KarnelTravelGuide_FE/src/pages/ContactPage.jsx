import { useState } from 'react';
import { sendContact } from '../api/publicApi.js';
import { LIMITS, validateContact } from '../utils/validators.js';
import '../styles/ContactPage.css';

const EMPTY_FORM = { fullName: '', email: '', phone: '', subject: '', message: '' };

const QUICK_TOPICS = [
  'General Inquiry',
  'Tour Booking & Packages',
  'Intercity Transport & Bus',
  'Hotel & Resort Stay',
  'Custom Group Itinerary',
];

const FAQS = [
  {
    q: 'How fast can I expect a response from your team?',
    a: 'Our travel support specialists reply within 1 to 2 hours during active operating hours (07:00 AM – 10:00 PM GMT+7). For urgent departure inquiries, call our 24/7 hotline directly.',
  },
  {
    q: 'Can I request a customized multi-day itinerary?',
    a: 'Yes, absolutely! Let us know your preferred destinations, group size, and travel dates in the message form, and our itinerary planners will craft a tailored package for you.',
  },
  {
    q: 'How do I modify or cancel an existing booking?',
    a: 'You can check your existing bookings under the "My Bookings" page. For direct assistance with rescheduling or cancellations, submit your Booking ID in the form or contact support.',
  },
  {
    q: 'What payment methods does Karnel Travel Guide support?',
    a: 'We accept international Visa, MasterCard, PayPal, and domestic banking transfers with 100% encrypted, secure transactions.',
  },
];

export default function ContactPage() {
  const [form, setForm] = useState(EMPTY_FORM);
  const [errors, setErrors] = useState({});
  const [submitting, setSubmitting] = useState(false);
  const [result, setResult] = useState(null); // { type: 'success' | 'error', text }

  function handleChange(event) {
    const { name, value } = event.target;
    setForm((current) => ({ ...current, [name]: value }));
    if (errors[name]) setErrors((current) => ({ ...current, [name]: undefined }));
  }

  function handleQuickTopic(topic) {
    setForm((current) => ({ ...current, subject: topic }));
    if (errors.subject) setErrors((current) => ({ ...current, subject: undefined }));
  }

  async function handleSubmit(event) {
    event.preventDefault();
    const found = validateContact(form);
    setErrors(found);
    setResult(null);
    if (Object.keys(found).length > 0) return;

    setSubmitting(true);
    try {
      await sendContact(form);
      setResult({
        type: 'success',
        text: 'Thank you! Your message has been sent successfully. One of our travel specialists will contact you shortly.',
      });
      setForm(EMPTY_FORM);
    } catch (error) {
      setResult({ type: 'error', text: error.message || 'Failed to send message. Please try again.' });
    } finally {
      setSubmitting(false);
    }
  }

  return (
    <main className="contact-page">
      {/* 1. HERO SECTION */}
      <section className="contact-hero" aria-labelledby="contact-hero-title">
        <div className="contact-container">
          <div className="contact-hero-content">
            <span className="contact-hero-pill">
              <i className="bi bi-chat-heart-fill" aria-hidden="true" />
              We Are Here For You
            </span>

            <h1 id="contact-hero-title">
              Let&apos;s Plan Your Next <span className="gradient-text">Unforgettable Journey</span>
            </h1>

            <p className="contact-hero-sub">
              Have questions about tour packages, intercity buses, boutique accommodations, or custom itineraries?
              Our friendly travel advisors are ready to assist you every step of the way.
            </p>

            <div className="contact-hero-badges">
              <span className="contact-hero-badge">
                <i className="bi bi-lightning-charge-fill" aria-hidden="true" />
                Average Reply: &lt; 2 Hours
              </span>
              <span className="contact-hero-badge">
                <i className="bi bi-headset" aria-hidden="true" />
                24/7 Dedicated Emergency Hotline
              </span>
              <span className="contact-hero-badge">
                <i className="bi bi-patch-check-fill" aria-hidden="true" />
                Verified Local Expertise
              </span>
            </div>
          </div>
        </div>
      </section>

      {/* 2. MAIN CONTENT (INFO PANEL + CONTACT FORM) */}
      <section className="contact-main-section" aria-label="Contact Information and Form">
        <div className="contact-container">
          <div className="contact-grid">
            {/* LEFT COLUMN: CONTACT CHANNELS */}
            <div className="contact-info-panel">
              <div className="contact-cards-group">
                {/* Phone */}
                <div className="contact-info-card">
                  <div className="contact-card-icon" aria-hidden="true">
                    <i className="bi bi-telephone-inbound-fill" />
                  </div>
                  <div className="contact-card-content">
                    <h3>Direct Hotline</h3>
                    <p>
                      <a href="tel:+842438289999">+84 (0) 24 3828 9999</a>
                    </p>
                    <span className="sub">Toll-free 24/7 for travelers on tour</span>
                  </div>
                </div>

                {/* Email */}
                <div className="contact-info-card">
                  <div className="contact-card-icon" aria-hidden="true">
                    <i className="bi bi-envelope-open-heart-fill" />
                  </div>
                  <div className="contact-card-content">
                    <h3>Email Inquiries</h3>
                    <p>
                      <a href="mailto:support@karneltravels.com">support@karneltravels.com</a>
                    </p>
                    <span className="sub">For general support &amp; custom itineraries</span>
                  </div>
                </div>

                {/* Headquarters */}
                <div className="contact-info-card">
                  <div className="contact-card-icon" aria-hidden="true">
                    <i className="bi bi-geo-alt-fill" />
                  </div>
                  <div className="contact-card-content">
                    <h3>Main Headquarters</h3>
                    <p>88 Tran Phu Street, Hai Chau District, Da Nang City, Vietnam</p>
                    <span className="sub">Open for in-person consultations</span>
                  </div>
                </div>

                {/* Operating Hours */}
                <div className="contact-info-card">
                  <div className="contact-card-icon" aria-hidden="true">
                    <i className="bi bi-clock-fill" />
                  </div>
                  <div className="contact-card-content">
                    <h3>Operating Hours</h3>
                    <p>Monday – Sunday: 07:00 AM – 10:00 PM</p>
                    <span className="sub">Indochina Time (GMT+7)</span>
                  </div>
                </div>
              </div>

              {/* Urgent Help Callout */}
              <div className="contact-urgent-box">
                <div className="contact-urgent-header">
                  <i className="bi bi-exclamation-diamond-fill" aria-hidden="true" />
                  <h4>Traveling within 24 hours?</h4>
                </div>
                <p>
                  If you need urgent assistance regarding same-day transport, late check-in, or weather updates,
                  please reach out to our emergency travel desk immediately.
                </p>
                <a href="tel:+842438289999" className="contact-urgent-btn">
                  <i className="bi bi-telephone-fill" aria-hidden="true" />
                  Call Urgent Hotline
                </a>
              </div>
            </div>

            {/* RIGHT COLUMN: MODERN FORM CARD */}
            <div className="contact-form-card">
              <div className="contact-form-header">
                <h2>Send Us a Message</h2>
                <p>
                  Tell us about your upcoming travel plans or questions.
                  Our specialists will get back to you with custom recommendations.
                </p>
              </div>

              <form className="contact-form" onSubmit={handleSubmit} noValidate>
                {/* Full Name */}
                <div className="contact-input-group">
                  <label htmlFor="contact-fullName" className="contact-label">
                    Full Name <span className="req">*</span>
                  </label>
                  <div className={`contact-input-wrapper ${errors.fullName ? 'has-error' : ''}`}>
                    <input
                      id="contact-fullName"
                      name="fullName"
                      type="text"
                      placeholder="e.g. Eleanor Vance"
                      required
                      value={form.fullName}
                      onChange={handleChange}
                      maxLength={LIMITS.fullName}
                      autoComplete="name"
                      aria-invalid={Boolean(errors.fullName)}
                    />
                    <i className="bi bi-person-fill contact-input-icon" aria-hidden="true" />
                  </div>
                  {errors.fullName && (
                    <span className="contact-error-msg" role="alert">
                      <i className="bi bi-exclamation-circle" aria-hidden="true" />
                      {errors.fullName}
                    </span>
                  )}
                </div>

                {/* Email and Phone Row */}
                <div className="contact-form-row">
                  {/* Email */}
                  <div className="contact-input-group">
                    <label htmlFor="contact-email" className="contact-label">
                      Email Address <span className="req">*</span>
                    </label>
                    <div className={`contact-input-wrapper ${errors.email ? 'has-error' : ''}`}>
                      <input
                        id="contact-email"
                        name="email"
                        type="email"
                        placeholder="you@example.com"
                        required
                        value={form.email}
                        onChange={handleChange}
                        maxLength={LIMITS.email}
                        autoComplete="email"
                        aria-invalid={Boolean(errors.email)}
                      />
                      <i className="bi bi-envelope-fill contact-input-icon" aria-hidden="true" />
                    </div>
                    {errors.email && (
                      <span className="contact-error-msg" role="alert">
                        <i className="bi bi-exclamation-circle" aria-hidden="true" />
                        {errors.email}
                      </span>
                    )}
                  </div>

                  {/* Phone */}
                  <div className="contact-input-group">
                    <label htmlFor="contact-phone" className="contact-label">
                      Phone Number
                    </label>
                    <div className={`contact-input-wrapper ${errors.phone ? 'has-error' : ''}`}>
                      <input
                        id="contact-phone"
                        name="phone"
                        type="tel"
                        placeholder="e.g. +84 912 345 678"
                        value={form.phone}
                        onChange={handleChange}
                        maxLength={LIMITS.phone}
                        autoComplete="tel"
                        aria-invalid={Boolean(errors.phone)}
                      />
                      <i className="bi bi-telephone-fill contact-input-icon" aria-hidden="true" />
                    </div>
                    {errors.phone && (
                      <span className="contact-error-msg" role="alert">
                        <i className="bi bi-exclamation-circle" aria-hidden="true" />
                        {errors.phone}
                      </span>
                    )}
                  </div>
                </div>

                {/* Quick Topic Chips */}
                <div className="contact-topics-wrap">
                  <span className="contact-topics-label">Suggested topics:</span>
                  <div className="contact-topics-pills">
                    {QUICK_TOPICS.map((topic) => (
                      <button
                        type="button"
                        key={topic}
                        className={`contact-topic-pill ${form.subject === topic ? 'active' : ''}`}
                        onClick={() => handleQuickTopic(topic)}
                      >
                        {topic}
                      </button>
                    ))}
                  </div>
                </div>

                {/* Subject */}
                <div className="contact-input-group">
                  <label htmlFor="contact-subject" className="contact-label">
                    Subject
                  </label>
                  <div className={`contact-input-wrapper ${errors.subject ? 'has-error' : ''}`}>
                    <input
                      id="contact-subject"
                      name="subject"
                      type="text"
                      placeholder="What can we help you with?"
                      value={form.subject}
                      onChange={handleChange}
                      maxLength={LIMITS.subject}
                      aria-invalid={Boolean(errors.subject)}
                    />
                    <i className="bi bi-chat-left-dots-fill contact-input-icon" aria-hidden="true" />
                  </div>
                  {errors.subject && (
                    <span className="contact-error-msg" role="alert">
                      <i className="bi bi-exclamation-circle" aria-hidden="true" />
                      {errors.subject}
                    </span>
                  )}
                </div>

                {/* Message */}
                <div className="contact-input-group">
                  <label htmlFor="contact-message" className="contact-label">
                    Message <span className="req">*</span>
                  </label>
                  <div className={`contact-input-wrapper ${errors.message ? 'has-error' : ''}`}>
                    <textarea
                      id="contact-message"
                      name="message"
                      rows={5}
                      placeholder="Tell us about your travel dates, preferred destinations, group size, or questions..."
                      required
                      value={form.message}
                      onChange={handleChange}
                      maxLength={LIMITS.text}
                      aria-invalid={Boolean(errors.message)}
                    />
                    <i className="bi bi-pencil-fill contact-input-icon" style={{ top: '16px' }} aria-hidden="true" />
                  </div>
                  {errors.message && (
                    <span className="contact-error-msg" role="alert">
                      <i className="bi bi-exclamation-circle" aria-hidden="true" />
                      {errors.message}
                    </span>
                  )}
                </div>

                {/* Result Alert */}
                {result && (
                  <div
                    className={`contact-notice ${result.type === 'success' ? 'contact-success' : 'contact-error'}`}
                    role="status"
                  >
                    <i
                      className={`bi ${result.type === 'success' ? 'bi-check-circle-fill' : 'bi-exclamation-triangle-fill'}`}
                      aria-hidden="true"
                    />
                    <span>{result.text}</span>
                  </div>
                )}

                {/* Submit Button */}
                <button
                  type="submit"
                  className="contact-submit-btn"
                  disabled={submitting}
                >
                  {submitting ? (
                    <>
                      <span className="spinner" aria-hidden="true" />
                      <span>Sending Your Request...</span>
                    </>
                  ) : (
                    <>
                      <span>Send Message</span>
                      <i className="bi bi-send-fill" aria-hidden="true" />
                    </>
                  )}
                </button>
              </form>
            </div>
          </div>
        </div>
      </section>

      {/* 3. FREQUENTLY ASKED QUESTIONS */}
      <section className="contact-faq-section" aria-labelledby="contact-faq-title">
        <div className="contact-container">
          <div className="contact-faq-header">
            <span className="contact-eyebrow">
              <i className="bi bi-question-circle-fill" aria-hidden="true" />
              Quick Answers
            </span>
            <h2 id="contact-faq-title">Frequently Asked Questions</h2>
            <p>Find fast answers to common questions about bookings, transport, and customer support.</p>
          </div>

          <div className="contact-faq-grid">
            {FAQS.map((faq) => (
              <div key={faq.q} className="contact-faq-item">
                <div className="contact-faq-question">
                  <i className="bi bi-chat-quote-fill" aria-hidden="true" />
                  <h3>{faq.q}</h3>
                </div>
                <p>{faq.a}</p>
              </div>
            ))}
          </div>
        </div>
      </section>
    </main>
  );
}
