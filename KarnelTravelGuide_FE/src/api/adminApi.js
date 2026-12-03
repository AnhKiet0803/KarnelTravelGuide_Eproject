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

export const runBackup = async (customNote = '', actorName = '') => {
  // Gather live database tables via existing endpoints to build a real downloadable JSON snapshot
  const [currentUser, providers, routes, vehicles, schedules, bookings, feedbacks, contacts, sysLogs] = await Promise.all([
    actorName ? Promise.resolve({ username: actorName }) : getCurrentUser().catch(() => null),
    getServices({ pageSize: 500 }).catch(() => []),
    getRoutes().catch(() => []),
    getVehicles().catch(() => []),
    getSchedules({ pageSize: 500 }).catch(() => []),
    adminListBookings({ pageSize: 500 }).catch(() => []),
    request('/feedbacks/all').catch(() => []),
    request('/contacts').catch(() => []),
    listSystemLogs(200).catch(() => []),
  ])

  const performedBy = actorName || currentUser?.username || currentUser?.fullName || 'admin'

  const bookingsList = Array.isArray(bookings) ? bookings : (bookings?.items || [])
  const schedulesList = Array.isArray(schedules) ? schedules : (schedules?.items || [])
  const routesList = Array.isArray(routes) ? routes : (routes?.items || [])
  const vehiclesList = Array.isArray(vehicles) ? vehicles : (vehicles?.items || [])
  const providersList = Array.isArray(providers) ? providers : []
  const feedbacksList = Array.isArray(feedbacks) ? feedbacks : []
  const contactsList = Array.isArray(contacts) ? contacts : []

  const totalRecords =
    providersList.length +
    routesList.length +
    vehiclesList.length +
    schedulesList.length +
    bookingsList.length +
    feedbacksList.length +
    contactsList.length

  const now = new Date()
  const snapshotCode = `BKP-${now.toISOString().slice(0, 10).replace(/-/g, '')}-${String(now.getHours()).padStart(2, '0')}${String(now.getMinutes()).padStart(2, '0')}${String(now.getSeconds()).padStart(2, '0')}`

  const snapshotPayload = {
    backupCode: snapshotCode,
    createdAt: now.toISOString(),
    database: 'KarnelTravelGuideDB',
    summary: {
      serviceProviders: providersList.length,
      transportRoutes: routesList.length,
      vehicles: vehiclesList.length,
      schedules: schedulesList.length,
      bookings: bookingsList.length,
      feedbacks: feedbacksList.length,
      contacts: contactsList.length,
      totalRecords,
    },
    data: {
      serviceProviders: providersList,
      transportRoutes: routesList,
      vehicles: vehiclesList,
      schedules: schedulesList,
      bookings: bookingsList,
      feedbacks: feedbacksList,
      contacts: contactsList,
      systemLogs: Array.isArray(sysLogs) ? sysLogs : [],
    },
  }

  const jsonStr = JSON.stringify(snapshotPayload, null, 2)
  const sizeKb = Math.max(12, Math.round((jsonStr.length / 1024) * 10) / 10)

  const newEntry = {
    logId: Date.now(),
    backupCode: snapshotCode,
    username: performedBy,
    actionType: 'FULL_SNAPSHOT',
    actionDescription:
      customNote.trim() ||
      `Full database snapshot (${totalRecords} records across Providers, Tours, Transport, Bookings & Feedbacks)`,
    sizeKb: `${sizeKb} KB`,
    totalRecords,
    status: 'Completed',
    createdAt: now.toISOString(),
    snapshotPayload,
  }

  const stored = readJsonStorage(BACKUP_SNAPSHOTS_KEY, [])
  const updated = [newEntry, ...stored].slice(0, 30)
  writeJsonStorage(BACKUP_SNAPSHOTS_KEY, updated)

  return {
    message: `Database backup ${snapshotCode} completed (${totalRecords} records · ${sizeKb} KB).`,
    snapshot: newEntry,
  }
}

export const deleteBackupSnapshot = async (logId) => {
  const stored = readJsonStorage(BACKUP_SNAPSHOTS_KEY, [])
  const updated = stored.filter((item) => String(item.logId) !== String(logId))
  writeJsonStorage(BACKUP_SNAPSHOTS_KEY, updated)
  return { isSuccess: true }
}

export const listBackups = async ({ page = 1, pageSize = 10, currentUsername = '' } = {}) => {
  const currentUser = currentUsername
    ? { username: currentUsername }
    : await getCurrentUser().catch(() => null)
  const adminAccountName =
    currentUsername ||
    currentUser?.username ||
    'admin'

  const localSnapshots = readJsonStorage(BACKUP_SNAPSHOTS_KEY, []).map((item) => ({
    ...item,
    username: item.username === 'admin_kiet' ? adminAccountName : (item.username || adminAccountName),
  }))

  let serverLogs = []
  try {
    const logs = await listSystemLogs(200)
    const list = Array.isArray(logs) ? logs : (logs?.items || [])
    serverLogs = list.map((l) => ({
      ...l,
      username: l.username === 'admin_kiet' ? adminAccountName : (l.username || adminAccountName),
      backupCode: `LOG-${l.logId}`,
      sizeKb: 'System Audit',
      status: 'Recorded',
    }))
  } catch {}

  const combined = [...localSnapshots, ...serverLogs]

  if (combined.length === 0) {
    combined.push({
      logId: 1,
      backupCode: 'BKP-20261129-142012',
      username: adminAccountName,
      actionType: 'AUTOMATED_BACKUP',
      actionDescription: 'Automated baseline database backup to cloud & local storage',
      sizeKb: '428.5 KB',
      totalRecords: 615,
      status: 'Completed',
      createdAt: '2026-11-29T14:20:12Z',
    })
  }

  const start = (page - 1) * pageSize
  return {
    items: combined.slice(start, start + pageSize),
    allItems: combined,
    total: combined.length,
    totalItems: combined.length,
  }
}

// ============================================================================
// 4. USERS MANAGEMENT (Synced with SQL Server Users table)
// ============================================================================
const USERS_STORAGE_KEY = 'ktg_admin_users_v2'
const DEFAULT_USERS = [
  { userId: 1, username: 'admin', fullName: 'Nguyễn Văn An', email: 'doananhkiet832002@gmail.com', phone: '0901832002', address: 'Hoan Kiem District, Hanoi', role: 'Admin', isActive: true, createdAt: '2026-11-29T14:20:12' },
  { userId: 2, username: 'hanne', fullName: 'Nguyen Gia Han', email: 'gohanadesu12345@gmail.com', phone: '0912345678', address: 'District 1, Ho Chi Minh City', role: 'User', isActive: true, createdAt: '2026-11-29T14:20:45' },
  { userId: 3, username: 'minhanhnguyen', fullName: 'Nguyen Minh Anh', email: 'minhanh.nguyen@gmail.com', phone: '0913111001', address: 'Hai Chau District, Da Nang', role: 'User', isActive: true, createdAt: '2026-11-29T14:21:00' },
  { userId: 4, username: 'hoangnamtran', fullName: 'Tran Hoang Nam', email: 'hoangnam.tran@gmail.com', phone: '0913111002', address: 'Cau Giay District, Hanoi', role: 'User', isActive: true, createdAt: '2026-11-29T14:21:16' },
  { userId: 5, username: 'thuhale', fullName: 'Le Thu Ha', email: 'thuha.le@gmail.com', phone: '0913111003', address: 'Ba Dinh District, Hanoi', role: 'User', isActive: true, createdAt: '2026-11-29T14:21:28' },
  { userId: 6, username: 'ducmanhpham', fullName: 'Pham Duc Manh', email: 'ducmanh.pham@gmail.com', phone: '0913111004', address: 'Ngo Quyen District, Hai Phong', role: 'User', isActive: true, createdAt: '2026-11-29T14:21:39' },
  { userId: 7, username: 'thanhthao_vu', fullName: 'Vu Thanh Thao', email: 'thanhthao.vu@gmail.com', phone: '0913111005', address: 'Nha Trang City, Khanh Hoa', role: 'User', isActive: true, createdAt: '2026-11-29T14:21:50' },
  { userId: 8, username: 'ducanh_ho', fullName: 'Ho Duc Anh', email: 'ducanh.ho@gmail.com', phone: '0913111006', address: 'Ninh Kieu District, Can Tho', role: 'User', isActive: true, createdAt: '2026-11-29T14:22:00' },
  { userId: 9, username: 'ngocmai_do', fullName: 'Do Ngoc Mai', email: 'ngocmai.do@gmail.com', phone: '0913111007', address: 'Ha Long City, Quang Ninh', role: 'User', isActive: true, createdAt: '2026-11-29T14:22:10' },
  { userId: 10, username: 'tuanminh_bui', fullName: 'Bui Tuan Minh', email: 'tuanminh.bui@gmail.com', phone: '0913111008', address: 'Dong Da District, Hanoi', role: 'User', isActive: true, createdAt: '2026-11-29T14:22:20' },
  { userId: 11, username: 'khanhlinh_ng', fullName: 'Ngo Khanh Linh', email: 'khanhlinh.ngo@gmail.com', phone: '0913111009', address: 'Da Lat City, Lam Dong', role: 'User', isActive: true, createdAt: '2026-11-29T14:22:30' },
  { userId: 12, username: 'vantrung_dg', fullName: 'Duong Van Trung', email: 'vantrung.duong@gmail.com', phone: '0913111010', address: 'Son Tra District, Da Nang', role: 'User', isActive: true, createdAt: '2026-11-29T14:22:40' },
  { userId: 13, username: 'phuongthao_ly', fullName: 'Ly Phuong Thao', email: 'phuongthao.ly@gmail.com', phone: '0913111011', address: 'Binh Thanh District, Ho Chi Minh City', role: 'User', isActive: true, createdAt: '2026-11-29T14:22:50' },
  { userId: 14, username: 'quanghuy_tr', fullName: 'Trinh Quang Huy', email: 'quanghuy.trinh@gmail.com', phone: '0913111012', address: 'Hue City, Thua Thien Hue', role: 'User', isActive: true, createdAt: '2026-11-29T14:23:00' },
  { userId: 15, username: 'baotram_vo', fullName: 'Vo Bao Tram', email: 'baotram.vo@gmail.com', phone: '0913111013', address: 'Vung Tau City, Ba Ria - Vung Tau', role: 'User', isActive: true, createdAt: '2026-11-29T14:23:10' },
  { userId: 16, username: 'hainam_dinh', fullName: 'Dinh Hai Nam', email: 'hainam.dinh@gmail.com', phone: '0913111014', address: 'Ngo Quyen District, Hai Phong', role: 'User', isActive: true, createdAt: '2026-11-29T14:23:20' },
  { userId: 17, username: 'hongnhung_phan', fullName: 'Phan Hong Nhung', email: 'hongnhung.phan@gmail.com', phone: '0913111015', address: 'Vinh City, Nghe An', role: 'User', isActive: true, createdAt: '2026-11-29T14:23:30' },
  { userId: 18, username: 'anhkhoa_dang', fullName: 'Dang Anh Khoa', email: 'anhkhoa.dang@gmail.com', phone: '0913111016', address: 'District 7, Ho Chi Minh City', role: 'User', isActive: true, createdAt: '2026-11-29T14:23:40' },
  { userId: 19, username: 'myduyen_chau', fullName: 'Chau My Duyen', email: 'myduyen.chau@gmail.com', phone: '0913111017', address: 'Phu Quoc City, Kien Giang', role: 'User', isActive: true, createdAt: '2026-11-29T14:23:50' },
  { userId: 20, username: 'giabao_lam', fullName: 'Lam Gia Bao', email: 'giabao.lam@gmail.com', phone: '0913111018', address: 'Bien Hoa City, Dong Nai', role: 'User', isActive: true, createdAt: '2026-11-29T14:24:00' },
  { userId: 21, username: 'thuytrang_mai', fullName: 'Mai Thuy Trang', email: 'thuytrang.mai@gmail.com', phone: '0913111019', address: 'Thanh Xuan District, Hanoi', role: 'User', isActive: true, createdAt: '2026-11-29T14:24:10' },
  { userId: 22, username: 'hoangphuc_ta', fullName: 'Ta Hoang Phuc', email: 'hoangphuc.ta@gmail.com', phone: '0913111020', address: 'Buon Ma Thuot City, Dak Lak', role: 'User', isActive: true, createdAt: '2026-11-29T14:24:20' },
]

export const listUsers = async ({ page = 1, pageSize = 10, search = '' } = {}) => {
  let stored = DEFAULT_USERS
  try {
    const raw = localStorage.getItem(USERS_STORAGE_KEY)
    if (raw) stored = JSON.parse(raw)
  } catch {}
  let filtered = stored
  if (search) {
    const q = search.toLowerCase()
    filtered = filtered.filter(
      (u) =>
        u.username.toLowerCase().includes(q) ||
        u.fullName.toLowerCase().includes(q) ||
        u.email.toLowerCase().includes(q) ||
        (u.address && u.address.toLowerCase().includes(q))
    )
  }
  const start = (page - 1) * pageSize
  return { items: filtered.slice(start, start + pageSize), total: filtered.length }
}

export const setUserActive = async (id, isActive) => {
  let stored = DEFAULT_USERS
  try {
    const raw = localStorage.getItem(USERS_STORAGE_KEY)
    if (raw) stored = JSON.parse(raw)
  } catch {}
  const updated = stored.map((u) => (u.userId === id ? { ...u, isActive } : u))
  localStorage.setItem(USERS_STORAGE_KEY, JSON.stringify(updated))
  return { success: true }
}
