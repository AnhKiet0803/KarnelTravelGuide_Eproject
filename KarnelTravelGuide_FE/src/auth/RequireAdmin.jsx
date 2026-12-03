import { useAuth } from './useAuth.js'

export default function RequireAdmin({ children, fallback = null }) {
  const { user, loading } = useAuth()

  if (loading) return <p className="ktg-loading">Checking your sign-in...</p>
  if (!user || user.role !== 'Admin') return fallback
  return children
}
