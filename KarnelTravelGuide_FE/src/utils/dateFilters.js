export function todayIso(ref = new Date()) {
  const local = new Date(ref.getTime() - ref.getTimezoneOffset() * 60000);
  return local.toISOString().slice(0, 10);
}

export function tomorrowIso(ref = new Date()) {
  const next = new Date(ref.getTime() + 86400000);
  return todayIso(next);
}

export function normalizeDateStr(raw) {
  if (!raw) return '';
  const str = String(raw).trim();
  const match = str.match(/^(\d{4}-\d{2}-\d{2})/);
  if (match) return match[1];
  const parsed = new Date(str);
  if (Number.isNaN(parsed.getTime())) return '';
  return todayIso(parsed);
}

/**
 * Returns true if rawDate is strictly before today's local calendar date.
 */
export function isDateInPast(rawDate, ref = new Date()) {
  const dateStr = normalizeDateStr(rawDate);
  if (!dateStr) return false;
  return dateStr < todayIso(ref);
}

/**
 * Returns true if a transport schedule's date is before today,
 * or if it is today and its departure time (HH:mm) has already passed.
 */
export function isScheduleInPast(rawDate, rawTime, ref = new Date()) {
  const dateStr = normalizeDateStr(rawDate);
  if (!dateStr) return false;
  const today = todayIso(ref);
  if (dateStr < today) return true;
  if (dateStr > today) return false;

  const match = String(rawTime || '').trim().match(/^(\d{1,2}):(\d{2})(?::(\d{2}))?/);
  if (!match) return false;
  const hour = Number(match[1]) || 0;
  const minute = Number(match[2]) || 0;
  const second = Number(match[3]) || 0;
  const depDateTime = new Date(
    ref.getFullYear(),
    ref.getMonth(),
    ref.getDate(),
    hour,
    minute,
    second
  );
  return depDateTime.getTime() < ref.getTime();
}

/**
 * Filters out past departures and sorts upcoming departures ascending by date.
 */
export function filterUpcomingDepartures(departures, ref = new Date()) {
  if (!Array.isArray(departures)) return [];
  return departures
    .filter((d) => !isDateInPast(d?.Date || d?.departureDate, ref))
    .sort((a, b) => {
      const da = normalizeDateStr(a?.Date || a?.departureDate) || '9999-12-31';
      const db = normalizeDateStr(b?.Date || b?.departureDate) || '9999-12-31';
      return da.localeCompare(db);
    });
}
