import { NavLink, Navigate, useNavigate, useLocation, useSearchParams } from 'react-router-dom'
import AdminLayout from '../components/AdminLayout'
import RequireAdmin from '../auth/RequireAdmin'
import LoginPage from '../pages/LoginPage'
import RegisterPage from '../pages/RegisterPage'
import ResetPasswordPage from '../pages/ResetPasswordPage'

export function UserLogin() {
  const navigate = useNavigate()
  const location = useLocation()
  const returnTo = location.state?.from || '/'
  return (
    <LoginPage
      onSuccess={(user) => {
        if (user.role === 'Admin') {
          navigate(location.state?.from || '/admin', { replace: true })
        } else {
          navigate(returnTo, { replace: true })
        }
      }}
    />
  )
}

export function AdminLogin() {
  const navigate = useNavigate()
  const location = useLocation()
  return (
    <main className="ktg-standalone-auth">
      <LoginPage
        variant="admin"
        onSuccess={() => navigate(location.state?.from || '/admin', { replace: true })}
      />
    </main>
  )
}

export function Register() {
  const navigate = useNavigate()
  const location = useLocation()
  return (
    <RegisterPage
      onSuccess={() => navigate('/login', { state: { from: location.state?.from } })}
    />
  )
}

export function ResetPassword() {
  const navigate = useNavigate()
  const [params] = useSearchParams()
  return <ResetPasswordPage token={params.get('token')} onSuccess={() => navigate('/login')} />
}

function adminLink(item, className) {
  return (
    <NavLink to={item.to} className={className} end={item.to === '/admin'}>
      {item.label}
    </NavLink>
  )
}

export function AdminPage({ children }) {
  return (
    <RequireAdmin fallback={<Navigate to="/admin/login" replace />}>
      <AdminLayout renderLink={adminLink}>{children}</AdminLayout>
    </RequireAdmin>
  )
}
