import { useCallback, useEffect, useRef, useState } from 'react'

export function usePagedList(fetcher, params) {
  const [version, setVersion] = useState(0)
  const [result, setResult] = useState({ id: '', items: [], total: 0, data: null, error: '' })
  const latest = useRef(0)
  const key = JSON.stringify(params)
  const id = `${key}#${version}`

  useEffect(() => {
    const ticket = ++latest.current
    const settle = (patch) => {
      if (latest.current === ticket) {
        setResult({ id: `${key}#${version}`, items: [], total: 0, data: null, error: '', ...patch })
      }
    }
    fetcher(JSON.parse(key))
      .then((data) => {
        const items = Array.isArray(data) ? data : (data?.items ?? [])
        const total = Array.isArray(data) ? data.length : (data?.total ?? data?.totalItems ?? items.length)
        settle({ items, total, data })
      })
      .catch((error) => settle({ error: error.message }))
  }, [fetcher, key, version])

  const reload = useCallback(() => setVersion((value) => value + 1), [])
  const loading = result.id !== id

  return { items: result.items, total: result.total, data: result.data, loading, error: loading ? '' : result.error, reload }
}
