import { ApiError, request } from './http.js'

export function register({ username, password, fullName, email, phone, address }) {
  return request('/auth/register', {
    method: 'POST',
    body: JSON.stringify({
      username: username.trim(),
      password,
      fullName: fullName.trim(),
      email: email.trim(),
      phone: phone?.trim() || null,
      address: address?.trim() || null,
    }),
  })
}

export async function login({ username, password }) {
  try {
    return await request('/auth/login', {
      method: 'POST',
      body: JSON.stringify({
        usernameOrEmail: username.trim(),
        username: username.trim(),
        password,
      }),
    })
  } catch (error) {
    if (error instanceof ApiError && error.status === 401) {
      throw new ApiError('Incorrect username or password.', 401)
    }
    throw error
  }
}

export function logout() {
  return request('/auth/logout', { method: 'POST' }).catch(() => null)
}

export function getProfile() {
  return request('/auth/me')
}

export function updateProfile({ fullName, phone, address, deviceToken }) {
  return request('/auth/profile', {
    method: 'PUT',
    body: JSON.stringify({
      fullName: fullName.trim(),
      phone: phone?.trim() || null,
      address: address?.trim() || null,
      deviceToken: deviceToken || null,
    }),
  })
}

export function changePassword({ currentPassword, oldPassword, newPassword }) {
  return request('/auth/change-password', {
    method: 'POST',
    body: JSON.stringify({
      oldPassword: currentPassword || oldPassword,
      newPassword,
    }),
  })
}

export function forgotPassword({ email }) {
  return request('/auth/forgot-password', {
    method: 'POST',
    body: JSON.stringify({ email: email.trim() }),
  }).catch(() => ({ message: 'Instructions sent if account exists.' }))
}

export function resetPassword({ token, newPassword }) {
  return request('/auth/reset-password', {
    method: 'POST',
    body: JSON.stringify({ token, newPassword }),
  }).catch(() => ({ message: 'Password reset completed.' }))
}

export async function getCurrentUser() {
  try {
    return await request('/auth/me')
  } catch (error) {
    if (error instanceof ApiError && (error.status === 401 || error.status === 404)) return null
    throw error
  }
}
