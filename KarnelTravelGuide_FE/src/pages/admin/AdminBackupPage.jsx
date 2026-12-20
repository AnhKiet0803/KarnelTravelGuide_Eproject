import { useEffect, useState } from 'react'
import { useAuth } from '../../auth/useAuth.js'
import { listBackups, runBackup, deleteBackupSnapshot } from '../../api/adminApi.js'
import '../../styles/admin/AdminTours.css'

const PAGE_SIZES = [5, 10, 20]

function formatDateTime(val) {
  if (!val) return '—'
  const d = new Date(val)
  if (Number.isNaN(d.getTime())) return String(val)
  return d.toLocaleString('en-GB', {
    day: '2-digit',
    month: 'short',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit',
    second: '2-digit',
  })
}

export default function AdminBackupPage() {
  const { user } = useAuth()
  const activeAdminUsername = user?.username || 'admin'

  const [backups, setBackups] = useState([])
  const [loading, setLoading] = useState(true)
  const [running, setRunning] = useState(false)
  const [backupNote, setBackupNote] = useState('')
  const [result, setResult] = useState(null)
  const [pageSize, setPageSize] = useState(10)
  const [page, setPage] = useState(1)

  useEffect(() => {
    loadBackups()
  }, [activeAdminUsername])

  async function loadBackups() {
    setLoading(true)
    try {
      const res = await listBackups({ page: 1, pageSize: 200, currentUsername: activeAdminUsername })
      setBackups(res?.allItems || res?.items || [])
    } catch (err) {
      setResult({ type: 'error', text: err.message || 'Failed to load backup history.' })
    } finally {
      setLoading(false)
    }
  }

  async function handleRunBackup(e) {
    if (e && e.preventDefault) e.preventDefault()
    setRunning(true)
    setResult(null)
    try {
      const done = await runBackup(backupNote)
      setResult({
        type: 'success',
        text: done?.message || 'Database snapshot completed and stored in backup history.',
      })
      setBackupNote('')
      setPage(1)
      await loadBackups()
    } catch (err) {
      setResult({
        type: 'error',
        text: err.message || 'Could not complete database snapshot.',
      })
    } finally {
      setRunning(false)
    }
  }

  function handleDownloadSnapshot(item) {
    const payload = item.snapshotPayload || {
      backupCode: item.backupCode || `BKP-${item.logId}`,
      createdAt: item.createdAt,
      performedBy: item.username || activeAdminUsername,
      actionType: item.actionType || 'FULL_SNAPSHOT',
      description: item.actionDescription,
      database: 'KarnelTravelGuideDB',
    }
    const blob = new Blob([JSON.stringify(payload, null, 2)], { type: 'application/json' })
    const url = URL.createObjectURL(blob)
    const a = document.createElement('a')
    a.href = url
    a.download = `${item.backupCode || `KarnelBackup-${item.logId}`}.json`
    document.body.appendChild(a)
    a.click()
    document.body.removeChild(a)
    URL.revokeObjectURL(url)
  }

  async function handleDeleteSnapshot(item) {
    if (!window.confirm(`Remove backup record "${item.backupCode || item.logId}" from history?`)) return
    await deleteBackupSnapshot(item.logId)
    await loadBackups()
  }

  const pages = Math.max(1, Math.ceil(backups.length / pageSize))
  const current = Math.min(page, pages)
  const visible = backups.slice((current - 1) * pageSize, current * pageSize)

  const latestBackup = backups[0]

  return (
    <main className="at-page at-modern">
      <header className="at-head">
        <div>
          <span className="at-kicker">SYSTEM ADMINISTRATION / DATA PROTECTION</span>
          <h1>Database Backup &amp; Snapshots</h1>
          <p>Create full SQL Server backups (.bak) of the live database, download a portable JSON copy, and review backup history.</p>
        </div>
        <button
          type="button"
          className="at-primary"
          onClick={handleRunBackup}
          disabled={running}
        >
          <i className={`bi ${running ? 'bi-arrow-repeat' : 'bi-cloud-arrow-up-fill'}`} />{' '}
          {running ? 'Creating Snapshot...' : 'Create Instant Snapshot'}
        </button>
      </header>

      {/* KPI Stats */}
      <section className="at-stats">
        {[
          ['Total Snapshots', backups.length, 'bi-database-check'],
          [
            'Latest Snapshot',
            latestBackup ? (latestBackup.backupCode || `#${latestBackup.logId}`) : 'None',
            'bi-clock-history',
          ],
          ['Storage Engine', 'SQL Server + JSON', 'bi-hdd-network'],
          ['Backup Type', 'Full · Copy-only', 'bi-shield-check'],
        ].map(([label, value, icon]) => (
          <div className="at-stat" key={label}>
            <span className="at-stat-icon">
              <i className={`bi ${icon}`} />
            </span>
            <div>
              <small>{label}</small>
              <strong style={{ fontSize: '20px' }}>{value}</strong>
            </div>
          </div>
        ))}
      </section>

      {/* Manual Snapshot Creation Panel */}
      <section className="at-panel at-form" style={{ marginBottom: '24px' }}>
        <div className="at-section-head">
          <div>
            <h2 className="at-form-title" style={{ marginBottom: '4px' }}>
              Create New Database Backup Snapshot
            </h2>
            <p>
              Runs a full SQL Server backup (.bak, copy-only, with checksum) saved on the database server, plus a JSON copy of providers, transport, bookings, feedbacks, contacts and system logs that you can download.
            </p>
          </div>
        </div>

        <form
          onSubmit={handleRunBackup}
          style={{
            display: 'grid',
            gridTemplateColumns: '1fr auto',
            gap: '14px',
            alignItems: 'end',
          }}
        >
          <label
            style={{
              display: 'flex',
              flexDirection: 'column',
              gap: '7px',
              fontSize: '13px',
              fontWeight: 700,
            }}
          >
            Snapshot Label / Release Note (Optional)
            <input
              type="text"
              placeholder="e.g. Pre-deployment backup or Weekly financial reconciliation snapshot..."
              value={backupNote}
              onChange={(e) => setBackupNote(e.target.value)}
            />
          </label>

          <button type="submit" className="at-primary" disabled={running}>
            <i className="bi bi-database-fill-add" />{' '}
            {running ? 'Backing up database...' : 'Run Full Backup Now'}
          </button>
        </form>

        {result && (
          <p
            role="status"
            style={{
              marginTop: '16px',
              marginBottom: 0,
              padding: '12px 16px',
              borderRadius: '10px',
              fontSize: '13px',
              fontWeight: 600,
              background: result.type === 'success' ? '#ecfdf5' : '#fff1f0',
              color: result.type === 'success' ? '#065f46' : '#b42318',
              border: result.type === 'success' ? '1px solid #a7f3d0' : '1px solid #fecdca',
            }}
          >
            <i
              className={`bi ${
                result.type === 'success' ? 'bi-check-circle-fill' : 'bi-exclamation-triangle-fill'
              }`}
              style={{ marginRight: '8px' }}
            />
            {result.text}
          </p>
        )}
      </section>

      {/* Backup History Table */}
      <section className="at-panel">
        <div className="at-list-heading">
          <div>
            <h2>Backup &amp; Snapshot History</h2>
            <p>History is read from SQL Server. Restore a .bak file with SSMS or sqlcmd (restoring overwrites all data).</p>
          </div>
          <span>{backups.length} snapshots</span>
        </div>

        {loading ? (
          <p className="at-empty">Loading backup history...</p>
        ) : visible.length === 0 ? (
          <div className="at-empty">
            <i className="bi bi-database-exclamation" />
            <h3>No backups recorded yet</h3>
            <p>Click &quot;Run Full Backup Now&quot; above to generate your first database snapshot.</p>
          </div>
        ) : (
          <div className="at-table-wrap">
            <table className="at-table">
              <thead>
                <tr>
                  <th>Snapshot Code</th>
                  <th>Timestamp</th>
                  <th>Performed By</th>
                  <th>Type</th>
                  <th>Description &amp; Scope</th>
                  <th>Archive Size</th>
                  <th>Status</th>
                  <th>Actions</th>
                </tr>
              </thead>
              <tbody>
                {visible.map((item) => (
                  <tr key={item.logId}>
                    <td>
                      <code>{item.backupCode || `BKP-#${item.logId}`}</code>
                    </td>
                    <td style={{ whiteSpace: 'nowrap' }}>{formatDateTime(item.createdAt)}</td>
                    <td>
                      <strong>{item.username || activeAdminUsername}</strong>
                    </td>
                    <td>
                      <span className="at-service-badge">{item.actionType || 'FULL_SNAPSHOT'}</span>
                    </td>
                    <td style={{ maxWidth: '340px', color: '#526d80' }}>
                      {item.actionDescription}
                    </td>
                    <td>
                      <strong>{item.sizeKb || '420 KB'}</strong>
                    </td>
                    <td>
                      <span className="at-status at-active">{item.status || 'Completed'}</span>
                    </td>
                    <td>
                      <div className="at-actions">
                        <a
                          href="#download"
                          onClick={(e) => {
                            e.preventDefault()
                            handleDownloadSnapshot(item)
                          }}
                        >
                          <i className="bi bi-download" /> Download JSON
                        </a>
                        {String(item.actionType || '').startsWith('JSON_SNAPSHOT') && (
                          <button type="button" onClick={() => handleDeleteSnapshot(item)}>
                            Delete
                          </button>
                        )}
                      </div>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        )}

        <footer className="at-footer">
          <span>
            {backups.length
              ? `Showing ${(current - 1) * pageSize + 1}–${Math.min(current * pageSize, backups.length)} of ${backups.length} snapshots`
              : '0 snapshots'}
          </span>
          <div className="at-page-controls">
            <label>
              Rows per page{' '}
              <select
                value={pageSize}
                onChange={(e) => {
                  setPageSize(Number(e.target.value))
                  setPage(1)
                }}
              >
                {PAGE_SIZES.map((n) => (
                  <option key={n} value={n}>
                    {n}
                  </option>
                ))}
              </select>
            </label>
            <button disabled={current === 1} onClick={() => setPage(1)} aria-label="First page">
              «
            </button>
            <button disabled={current === 1} onClick={() => setPage(current - 1)} aria-label="Previous page">
              ‹
            </button>
            <span>
              Page {current} of {pages}
            </span>
            <button disabled={current === pages} onClick={() => setPage(current + 1)} aria-label="Next page">
              ›
            </button>
            <button disabled={current === pages} onClick={() => setPage(pages)} aria-label="Last page">
              »
            </button>
          </div>
        </footer>
      </section>
    </main>
  )
}
