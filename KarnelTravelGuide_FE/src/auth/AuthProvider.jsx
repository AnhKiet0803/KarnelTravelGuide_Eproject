import { useCallback, useEffect, useMemo, useState } from 'react'
import { getCurrentUser, login, logout } from '../api/authApi.js'
import { AuthContext } from './AuthContext.js'

export default function AuthProvider({ children }) {
  const [user, setUser] = useState(null)
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    let cancelled = false
    const token = localStorage.getItem('token')
    if (!token) {
      setLoading(false)
      return
    }

    getCurrentUser()
      .then((current) => {
        if (!cancelled) setUser(current)
      })
      .catch(() => {
        localStorage.removeItem('token')
      })
      .finally(() => {
        if (!cancelled) setLoading(false)
      })
    return () => {
      cancelled = true
    }
  }, [])

  const signIn = useCallback(async (credentials) => {
    const signedIn = await login(credentials)
    const token = signedIn?.accessToken || signedIn?.token
    if (token) localStorage.setItem('token', token)
    let currentUser = signedIn?.user || signedIn
    try {
      const fullProfile = await getCurrentUser()
      if (fullProfile) currentUser = fullProfile
    } catch {
      // Fallback to login payload if /auth/me fails
    }
    setUser(currentUser)
    return currentUser
  }, [])

  const signOut = useCallback(async () => {
    try {
      await logout()
    } finally {
      localStorage.removeItem('token')
      setUser(null)
    }
  }, [])

  const value = useMemo(() => ({ user, loading, signIn, signOut }), [user, loading, signIn, signOut])

  return <AuthContext.Provider value={value}>{children}</AuthContext.Provider>
}
