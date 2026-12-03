import { request } from './http.js'

export function sendContact({ fullName, email, phone, subject, message }) {
  return request('/contacts', {
    method: 'POST',
    body: JSON.stringify({
      fullName: fullName.trim(),
      email: email.trim(),
      phone: phone?.trim() || null,
      subject: subject?.trim() || null,
      message: message.trim(),
    }),
  })
}

export function sendFeedback({ targetType = 'GENERAL', targetId = null, fullName, email, rating, title, content }) {
  return request('/feedbacks', {
    method: 'POST',
    body: JSON.stringify({
      targetType: targetType || 'GENERAL',
      targetId: targetId ? Number(targetId) : null,
      fullName: fullName.trim(),
      email: email.trim(),
      rating: rating === '' || rating == null ? 5 : Number(rating),
      title: title?.trim() || null,
      content: content.trim(),
    }),
  })
}

export async function getApprovedFeedbacks(targetType = null, targetId = null) {
  const query = new URLSearchParams()
  if (targetType) query.set('targetType', targetType)
  if (targetId) query.set('targetId', targetId)
  const qs = query.toString()
  const path = qs ? `/feedbacks?${qs}` : '/feedbacks'
  const data = await request(path)
  return Array.isArray(data) ? data : (data?.items ?? [])
}
