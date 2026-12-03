import { request } from './http.js';

export function getRecommendations(recentlyViewed = [], count = 6) {
  return request('/recommendations', {
    method: 'POST',
    body: JSON.stringify({ recentlyViewed, count }),
  });
}

export function trackExperienceView(itemType, itemId) {
  return request('/recommendations/view', {
    method: 'POST',
    body: JSON.stringify({
      itemType: String(itemType).toUpperCase(),
      itemId: Number(itemId),
    }),
  }).catch(() => {});
}

export function aiNaturalSearch(query) {
  return request('/recommendations/search', {
    method: 'POST',
    body: JSON.stringify({ query }),
  });
}

export function askTravelAssistant(message) {
  return request('/assistant/ask', {
    method: 'POST',
    body: JSON.stringify({ message }),
  });
}
