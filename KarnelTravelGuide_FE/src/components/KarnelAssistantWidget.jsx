import { useState, useRef, useEffect } from 'react';
import { Link } from 'react-router-dom';
import { askTravelAssistant, getRecommendations } from '../api/aiApi.js';
import { getRecentlyViewed } from '../utils/recentlyViewed.js';
import '../styles/karnel-assistant.css';

const MASCOT_IMG = '/images/karnel-AI.jpg';

const FALLBACK_CARDS = [
  {
    key: 'SPOT_HALONG',
    name: 'Ha Long Bay',
    reason: 'Emerald waters, limestone islands, and luxury overnight cruises.',
    imageUrl: 'https://images.unsplash.com/photo-1528127269322-539801943592?auto=format&fit=crop&w=400&q=80',
    actionUrl: '/tours',
  },
  {
    key: 'SPOT_SAPA',
    name: 'Sa Pa Highlands',
    reason: 'Terraced rice valleys, cool mountain air, and cultural trekking.',
    imageUrl: 'https://images.unsplash.com/photo-1555921015-5532091f6026?auto=format&fit=crop&w=400&q=80',
    actionUrl: '/tours',
  },
];

const SUGGESTIONS = [
  { label: 'Popular Tours', prompt: 'Find active tours to Ha Long or Da Nang under 300 USD' },
  { label: '5-Star Resorts', prompt: 'Recommend 5-star resorts in Phu Quoc or Da Nang' },
  { label: 'Transport Schedules', prompt: 'Show available Limousine or bus schedules with open seats' },
  { label: 'Active Promotions', prompt: 'What promotions or discount codes are currently active?' },
  { label: 'My Bookings', prompt: 'Check my recent bookings and payment status' },
];

const TOOL_LABELS = {
  searchTours: 'Search Tours',
  searchStaysAndDining: 'Stays & Dining',
  searchTransportSchedules: 'Transport Schedules',
  searchTouristSpots: '📍 Tourist Spots',
  getActivePromotions: 'Active Promotions',
  getMyBookings: 'My Bookings',
  lookupBookingByCode: '🔎 Booking Lookup',
};

function createInitialMessages(cards) {
  return [
    {
      role: 'assistant',
      text: 'Welcome! Where would you like to explore next? I can help you find tours, hotels, transport schedules, active promotions, or check your bookings.',
      steps: [],
      cards,
    },
  ];
}

function formatCleanLines(rawText) {
  if (!rawText) return [];
  // Strip markdown bold/italic asterisks & backticks, and split inline dash separators onto new lines
  const cleaned = String(rawText)
    .replace(/\*\*/g, '')
    .replace(/\*/g, '')
    .replace(/`/g, '')
    .replace(/\s+—\s+/g, '\n   ')
    .replace(/\r\n/g, '\n');

  return cleaned
    .split('\n')
    .map((line) => line.replace(/^\s*-\s+/, '• ').trimEnd());
}

export default function KarnelAssistantWidget() {
  const [open, setOpen] = useState(false);
  const [input, setInput] = useState('');
  const [busy, setBusy] = useState(false);
  const [featuredCards, setFeaturedCards] = useState(FALLBACK_CARDS);
  const [messages, setMessages] = useState(() => createInitialMessages(FALLBACK_CARDS));

  const scrollRef = useRef(null);
  const loadedRecsRef = useRef(false);

  useEffect(() => {
    if (!open || loadedRecsRef.current) return;
    loadedRecsRef.current = true;

    getRecommendations(getRecentlyViewed(), 3)
      .then((res) => {
        if (res?.items?.length > 0) {
          const mapped = res.items.slice(0, 3).map((item) => ({
            key: item.key,
            name: item.name,
            reason: item.reason || `Explore ${item.locationName || 'Vietnam'}`,
            imageUrl: item.imageUrl || FALLBACK_CARDS[0].imageUrl,
            actionUrl: item.actionUrl || '/tours',
          }));
          setFeaturedCards(mapped);
          setMessages((prev) => {
            if (prev.length === 1 && prev[0].role === 'assistant') {
              return [{ ...prev[0], cards: mapped }];
            }
            return prev;
          });
        }
      })
      .catch(() => {});
  }, [open]);

  useEffect(() => {
    if (scrollRef.current) {
      scrollRef.current.scrollTop = scrollRef.current.scrollHeight;
    }
  }, [messages, busy, open]);

  function resetChat() {
    setMessages(createInitialMessages(featuredCards));
    setInput('');
  }

  async function send(text) {
    const q = (text ?? input).trim();
    if (!q || busy) return;

    setInput('');
    setMessages((m) => [...m, { role: 'user', text: q }]);
    setBusy(true);

    try {
      const data = await askTravelAssistant(q);
      setMessages((m) => [
        ...m,
        {
          role: 'assistant',
          text: data?.answer || 'I could not find matching details right now. Please try another question.',
          steps: data?.steps ?? [],
          isError: data?.isError,
        },
      ]);
    } catch (err) {
      setMessages((m) => [
        ...m,
        {
          role: 'assistant',
          text: err?.message || 'Unable to reach Karnel AI Assistant right now. Please try again shortly.',
          steps: [],
          isError: true,
        },
      ]);
    } finally {
      setBusy(false);
    }
  }

  return (
    <>
      {/* Closed State: Floating Mascot Launcher */}
      {!open && (
        <div className="kai-launcher-wrap">
          <span className="kai-launcher-tooltip">✨ Ask Karnel AI Assistant</span>
          <button
            type="button"
            className="kai-launcher-btn"
            onClick={() => setOpen(true)}
            aria-label="Open Karnel AI Travel Assistant"
          >
            <img
              src={MASCOT_IMG}
              alt="Karnel AI Mascot"
              className="kai-launcher-avatar"
            />
            <span className="kai-online-dot" aria-hidden="true" />
          </button>
        </div>
      )}

      {/* Open State: 2-Column Travel Assistant Modal */}
      {open && (
        <aside className="kai-window" aria-label="Karnel Travel Guide AI Assistant">
          {/* Left Aqua Sidebar */}
          <div className="kai-sidebar">
            <div className="kai-sidebar-logo">
              <i className="bi bi-compass-fill" />
            </div>
            <h2 className="kai-sidebar-title">
              Karnel
              <br />
              Travel Guide
            </h2>
            <span className="kai-sidebar-badge">
              AI Assistant
            </span>

            <div className="kai-sidebar-mascot-wrap">
              <img
                src={MASCOT_IMG}
                alt="Karnel AI Explorer Mascot"
                className="kai-sidebar-mascot"
              />
            </div>

            <div className="kai-sidebar-actions">
              <button
                type="button"
                className="kai-side-btn-primary"
                onClick={resetChat}
              >
                New Chat
              </button>
              <Link
                to="/contact"
                className="kai-side-btn-outline"
                onClick={() => setOpen(false)}
              >
                Contact Us
              </Link>
            </div>
          </div>

          {/* Right Main Chat Area */}
          <div className="kai-main">
            {/* Teal Header */}
            <header className="kai-header">
              <div className="kai-header-left">
                <div className="kai-header-icon">
                  <img src={MASCOT_IMG} alt="Karnel Bot" />
                </div>
                <div>
                  <div className="kai-header-title">Karnel Travel Guide</div>
                  <div className="kai-header-sub">Karnel Chatbot</div>
                </div>
                <span className="kai-header-pill">AI Assistant</span>
              </div>

              <div className="kai-header-actions">
                <button
                  type="button"
                  className="kai-icon-btn"
                  onClick={resetChat}
                  title="Clear conversation"
                  aria-label="Clear conversation"
                >
                  <i className="bi bi-three-dots" />
                </button>
                <button
                  type="button"
                  className="kai-icon-btn"
                  onClick={() => setOpen(false)}
                  title="Close assistant"
                  aria-label="Close assistant"
                >
                  <i className="bi bi-x-lg" />
                </button>
              </div>
            </header>

            {/* Messages Feed */}
            <div className="kai-messages" ref={scrollRef}>
              {messages.map((m, idx) => {
                const isUser = m.role === 'user';
                return (
                  <div key={idx} className={`kai-msg-row ${isUser ? 'user' : 'assistant'}`}>
                    {!isUser && (
                      <img
                        src={MASCOT_IMG}
                        alt="AI"
                        className="kai-bot-avatar"
                      />
                    )}
                    <div className="kai-msg-content">
                      {m.steps?.length > 0 && (
                        <div className="kai-steps">
                          {m.steps.map((s, i) => (
                            <span
                              key={i}
                              className="kai-step-badge"
                              title={JSON.stringify(s.args)}
                            >
                              {TOOL_LABELS[s.function] ?? s.function}
                            </span>
                          ))}
                        </div>
                      )}

                      <div
                        className={`kai-bubble ${
                          isUser ? 'user' : m.isError ? 'error' : 'assistant'
                        }`}
                      >
                        {isUser
                          ? m.text
                          : formatCleanLines(m.text).map((line, lineIdx) =>
                              line === '' ? (
                                <div key={lineIdx} style={{ height: 8 }} />
                              ) : (
                                <div
                                  key={lineIdx}
                                  style={{
                                    fontWeight:
                                      lineIdx === 0 && line.endsWith(':')
                                        ? 700
                                        : /^\d+\.\s/.test(line) || line.startsWith('• ')
                                        ? 600
                                        : 400,
                                    marginTop:
                                      /^\d+\.\s/.test(line) || line.startsWith('• ')
                                        ? 6
                                        : 2,
                                  }}
                                >
                                  {line}
                                </div>
                              )
                            )}
                      </div>

                      {m.cards?.length > 0 && (
                        <div className="kai-cards-strip">
                          {m.cards.map((card) => (
                            <Link
                              key={card.key}
                              to={card.actionUrl}
                              className="kai-mini-card"
                              onClick={() => setOpen(false)}
                            >
                              <img
                                src={card.imageUrl}
                                alt={card.name}
                                onError={(e) => {
                                  e.currentTarget.onerror = null;
                                  e.currentTarget.src = FALLBACK_CARDS[0].imageUrl;
                                }}
                              />
                              <div className="kai-mini-card-body">
                                <div className="kai-mini-card-title">{card.name}</div>
                                <div className="kai-mini-card-desc">{card.reason}</div>
                              </div>
                            </Link>
                          ))}
                        </div>
                      )}
                    </div>
                  </div>
                );
              })}

              {busy && (
                <div className="kai-msg-row assistant">
                  <img src={MASCOT_IMG} alt="AI" className="kai-bot-avatar" />
                  <div className="kai-msg-content">
                    <div className="kai-bubble assistant">
                      ✨ Checking live tours, hotels & schedules...
                    </div>
                  </div>
                </div>
              )}
            </div>

            {/* Quick Suggestion Chips */}
            <div className="kai-chips">
              {SUGGESTIONS.map((s) => (
                <button
                  key={s.label}
                  type="button"
                  className="kai-chip"
                  disabled={busy}
                  onClick={() => send(s.prompt)}
                >
                  {s.label}
                </button>
              ))}
            </div>

            {/* Input Form */}
            <form
              className="kai-input-form"
              onSubmit={(e) => {
                e.preventDefault();
                send();
              }}
            >
              <input
                type="text"
                className="kai-input"
                placeholder="Type a message..."
                value={input}
                onChange={(e) => setInput(e.target.value)}
                maxLength={500}
                disabled={busy}
              />
              <button
                type="submit"
                className="kai-send-btn"
                disabled={busy || !input.trim()}
                aria-label="Send message"
              >
                <i className="bi bi-send-fill" />
              </button>
            </form>
          </div>
        </aside>
      )}
    </>
  );
}
