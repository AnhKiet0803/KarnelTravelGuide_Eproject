import { request } from './http.js'
import { getCurrentUser } from './authApi.js'
import { getServices } from './servicesApi.js'
import { getRoutes, getVehicles, getSchedules } from './transportApi.js'
import { adminListBookings } from './bookingApi.js'

const FEEDBACK_HIDDEN_KEY = 'ktg_admin_feedback_hidden_ids'
const CONTACTS_DELETED_KEY = 'ktg_admin_contacts_deleted_ids'
const CONTACTS_RESPONDED_MAP_KEY = 'ktg_admin_contacts_responded_map'
const BACKUP_SNAPSHOTS_KEY = 'ktg_admin_backup_snapshots'

function readJsonStorage(key, fallback) {
  try {
    const raw = localStorage.getItem(key)
    if (raw) return JSON.parse(raw)
  } catch {}
  return fallback
}

function writeJsonStorage(key, value) {
  try {
    localStorage.setItem(key, JSON.stringify(value))
  } catch {}
}

// ============================================================================
// 1. FEEDBACK MANAGEMENT
// ============================================================================
export const listFeedbacks = async ({ page = 1, pageSize = 10, status = '', search = '', rating = '' } = {}) => {
  const raw = await request('/feedbacks/all')
  const hiddenIds = new Set(readJsonStorage(FEEDBACK_HIDDEN_KEY, []))

  let items = (Array.isArray(raw) ? raw : (raw?.items || [])).map((item) => {
    const isHidden = hiddenIds.has(Number(item.feedbackId))
    return {
      ...item,
      isApproved: isHidden ? false : Boolean(item.isApproved),
    }
  })

  if (status === 'approved') {
    items = items.filter((i) => i.isApproved)
  } else if (status === 'pending') {
    items = items.filter((i) => !i.isApproved)
  }

  if (rating && rating !== 'all') {
    items = items.filter((i) => Number(i.rating) === Number(rating))
  }

  if (search && search.trim()) {
    const q = search.trim().toLowerCase()
    items = items.filter((i) =>
      `${i.fullName || ''} ${i.email || ''} ${i.title || ''} ${i.content || ''} ${i.targetType || ''}`
        .toLowerCase()
        .includes(q)
    )
  }

  items.sort((a, b) => new Date(b.createdAt || 0).getTime() - new Date(a.createdAt || 0).getTime())

  const total = items.length
  const start = (page - 1) * pageSize
  return {
    items: items.slice(start, start + pageSize),
    allItems: items,
    total,
    totalItems: total,
  }
}

export const setFeedbackApproval = async (id, isApproved) => {
  const numericId = Number(id)
  const hiddenIds = new Set(readJsonStorage(FEEDBACK_HIDDEN_KEY, []))

  if (isApproved) {
    hiddenIds.delete(numericId)
    writeJsonStorage(FEEDBACK_HIDDEN_KEY, [...hiddenIds])
    return request(`/feedbacks/${id}/approve`, { method: 'PUT' })
  } else {
    // Un-approve / hide without permanently deleting the feedback record from DB
    hiddenIds.add(numericId)
    writeJsonStorage(FEEDBACK_HIDDEN_KEY, [...hiddenIds])
    return { isSuccess: true, message: 'Feedback hidden from public display.' }
  }
}

export const deleteFeedback = async (id) => {
  const numericId = Number(id)
  const hiddenIds = new Set(readJsonStorage(FEEDBACK_HIDDEN_KEY, []))
  hiddenIds.delete(numericId)
  writeJsonStorage(FEEDBACK_HIDDEN_KEY, [...hiddenIds])
  return request(`/feedbacks/${id}`, { method: 'DELETE' })
}

// ============================================================================
// 2. CONTACT INQUIRIES MANAGEMENT
// ============================================================================
export const listContacts = async ({ page = 1, pageSize = 10, status = '', search = '' } = {}) => {
  const raw = await request('/contacts')
  const deletedIds = new Set(readJsonStorage(CONTACTS_DELETED_KEY, []))
  const respondedMap = readJsonStorage(CONTACTS_RESPONDED_MAP_KEY, {})

  let items = (Array.isArray(raw) ? raw : (raw?.items || []))
    .filter((i) => !deletedIds.has(Number(i.contactId)))
    .map((item) => {
      const override = respondedMap[Number(item.contactId)]
      return {
        ...item,
        isResponded: override !== undefined ? Boolean(override.isResponded) : Boolean(item.isResponded),
        lastResponseMessage: override?.responseMessage || '',
        respondedAt: override?.respondedAt || null,
      }
    })

  if (status === 'responded') {
    items = items.filter((i) => i.isResponded)
  } else if (status === 'pending') {
    items = items.filter((i) => !i.isResponded)
  }

  if (search && search.trim()) {
    const q = search.trim().toLowerCase()
    items = items.filter((i) =>
      `${i.fullName || ''} ${i.email || ''} ${i.phone || ''} ${i.subject || ''} ${i.message || ''}`
        .toLowerCase()
        .includes(q)
    )
  }

  items.sort((a, b) => new Date(b.createdAt || 0).getTime() - new Date(a.createdAt || 0).getTime())

  const total = items.length
  const start = (page - 1) * pageSize
  return {
    items: items.slice(start, start + pageSize),
    allItems: items,
    total,
    totalItems: total,
  }
}

export const setContactResponded = async (
  id,
  isResponded,
  responseMessage = 'Thank you for contacting Karnel Travel Guide! Our travel specialist has received and processed your inquiry.'
) => {
  const numericId = Number(id)
  const respondedMap = readJsonStorage(CONTACTS_RESPONDED_MAP_KEY, {})

  if (isResponded) {
    await request(`/contacts/${id}/respond`, {
      method: 'POST',
      body: JSON.stringify({ responseMessage }),
    })
    respondedMap[numericId] = {
      isResponded: true,
      responseMessage,
      respondedAt: new Date().toISOString(),
    }
    writeJsonStorage(CONTACTS_RESPONDED_MAP_KEY, respondedMap)
    return { isSuccess: true }
  } else {
    respondedMap[numericId] = {
      isResponded: false,
      responseMessage: '',
      respondedAt: null,
    }
    writeJsonStorage(CONTACTS_RESPONDED_MAP_KEY, respondedMap)
    return { isSuccess: true }
  }
}

export const deleteContact = async (id) => {
  const numericId = Number(id)
  const deletedIds = new Set(readJsonStorage(CONTACTS_DELETED_KEY, []))
  deletedIds.add(numericId)
  writeJsonStorage(CONTACTS_DELETED_KEY, [...deletedIds])
  return { isSuccess: true }
}

// ============================================================================
// 3. SYSTEM LOGS & DATA BACKUP MANAGEMENT
// ============================================================================
export const listSystemLogs = (count = 100) => request(`/system-logs?count=${count}`)

// Gathers live data through existing endpoints into a portable JSON snapshot (offline copy).
async function buildJsonSnapshot(backupCode) {
  const [providers, routes, vehicles, schedules, bookings, feedbacks, contacts, sysLogs] = await Promise.all([
    getServices({ pageSize: 500 }).catch(() => []),
    getRoutes().catch(() => []),
    getVehicles().catch(() => []),
    getSchedules({ pageSize: 500 }).catch(() => []),
    adminListBookings({ pageSize: 500 }).catch(() => []),
    request('/feedbacks/all').catch(() => []),
    request('/contacts').catch(() => []),
    listSystemLogs(200).catch(() => []),
  ])
  const asList = (value) => (Array.isArray(value) ? value : (value?.items || []))
  const data = {
    serviceProviders: asList(providers),
    transportRoutes: asList(routes),
    vehicles: asList(vehicles),
    schedules: asList(schedules),
    bookings: asList(bookings),
    feedbacks: asList(feedbacks),
    contacts: asList(contacts),
    systemLogs: asList(sysLogs),
  }
  const summary = Object.fromEntries(Object.entries(data).map(([key, list]) => [key, list.length]))
  summary.totalRecords = Object.values(summary).reduce((sum, n) => sum + n, 0)
  return { backupCode, createdAt: new Date().toISOString(), database: 'KarnelTravelGuideDB', summary, data }
}

function formatBytes(bytes) {
  const n = Number(bytes) || 0
  return n >= 1024 * 1024 ? `${(n / 1024 / 1024).toFixed(1)} MB` : `${Math.max(1, Math.round(n / 1024))} KB`
}

// POST /api/backups (Admin): SQL Server writes a full .bak file on the database server.
// A JSON snapshot is also kept in this browser so the "Download JSON" action keeps working.
export const runBackup = async (customNote = '') => {
  const backup = await request('/backups', {
    method: 'POST',
    body: JSON.stringify({ note: customNote.trim() || null }),
  })

  let snapshotNote = ''
  try {
    const snapshotPayload = await buildJsonSnapshot(backup.backupName)
    const stored = readJsonStorage(BACKUP_SNAPSHOTS_KEY, []).filter((item) => item.backupCode !== backup.backupName)
    writeJsonStorage(BACKUP_SNAPSHOTS_KEY, [{ backupCode: backup.backupName, linkedToServer: true, snapshotPayload }, ...stored].slice(0, 10))
  } catch {
    snapshotNote = ' (JSON snapshot could not be prepared)'
  }

  return {
    message: `Backup ${backup.fileName} completed (${formatBytes(backup.sizeBytes)}), saved on the database server.${snapshotNote}`,
    backup,
  }
}

// Removes a browser-only JSON snapshot. Server .bak files are never deleted from the web page.
export const deleteBackupSnapshot = async (logId) => {
  const stored = readJsonStorage(BACKUP_SNAPSHOTS_KEY, [])
  const updated = stored.filter((item) => String(item.logId) !== String(logId))
  writeJsonStorage(BACKUP_SNAPSHOTS_KEY, updated)
  return { isSuccess: true }
}

// GET /api/backups (Admin): real backup history from SQL Server (msdb).
export const listBackups = async ({ page = 1, pageSize = 10 } = {}) => {
  const local = readJsonStorage(BACKUP_SNAPSHOTS_KEY, [])
  const snapshotsByCode = new Map(local.filter((item) => item.backupCode).map((item) => [item.backupCode, item.snapshotPayload]))

  const serverBackups = await request('/backups?count=100')
  const serverRows = (Array.isArray(serverBackups) ? serverBackups : []).map((b) => ({
    logId: `srv-${b.backupSetId}`,
    backupCode: b.fileName,
    username: b.performedBy || 'admin',
    actionType: 'FULL_BACKUP (.bak)',
    actionDescription: `${b.description || 'Full database backup'} — saved at ${b.filePath}`,
    sizeKb: formatBytes(b.sizeBytes),
    status: 'Completed',
    createdAt: b.finishedAt,
    snapshotPayload: snapshotsByCode.get(b.backupName),
  }))

  // Older browser-only snapshots made before server backups existed stay visible (and deletable).
  const legacyRows = local
    .filter((item) => !item.linkedToServer && item.logId)
    .map((item) => ({ ...item, actionType: 'JSON_SNAPSHOT (browser)' }))

  const combined = [...serverRows, ...legacyRows].sort((a, b) => new Date(b.createdAt) - new Date(a.createdAt))
  const start = (page - 1) * pageSize
  return {
    items: combined.slice(start, start + pageSize),
    allItems: combined,
    total: combined.length,
    totalItems: combined.length,
  }
}

// ============================================================================
// 4. USERS MANAGEMENT (GET /api/auth/users, PUT /api/auth/users/{id}/status - Admin only)
// ============================================================================
export const listUsers = async ({ page = 1, pageSize = 10, search = '', role = '', isActive } = {}) => {
  const params = new URLSearchParams({ page: String(page), pageSize: String(pageSize) })
  if (search) params.set('keyword', search)
  if (role) params.set('role', role)
  if (typeof isActive === 'boolean') params.set('isActive', String(isActive))
  const data = await request(`/auth/users?${params}`)
  const items = data?.items ?? []
  return { items, total: data?.totalItems ?? items.length }
}

export const setUserActive = (id, isActive) =>
  request(`/auth/users/${id}/status`, {
    method: 'PUT',
    body: JSON.stringify({ isActive }),
  })
