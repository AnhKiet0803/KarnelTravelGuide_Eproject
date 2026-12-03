const STORAGE_KEY = 'ktg_recently_viewed';
const MAX_ITEMS = 15;

export function getRecentlyViewed() {
  try {
    const raw = localStorage.getItem(STORAGE_KEY);
    const list = raw ? JSON.parse(raw) : [];
    return Array.isArray(list) ? list : [];
  } catch {
    return [];
  }
}

export function addRecentlyViewed(itemType, itemId) {
  const id = Number(itemId);
  if (!Number.isInteger(id) || id <= 0 || !itemType) return;

  const type = String(itemType).toUpperCase();
  const next = [
    { itemType: type, itemId: id },
    ...getRecentlyViewed().filter(
      (x) => !(x.itemType === type && Number(x.itemId) === id)
    ),
  ].slice(0, MAX_ITEMS);

  try {
    localStorage.setItem(STORAGE_KEY, JSON.stringify(next));
  } catch {
    // ignore storage quota errors
  }
}
