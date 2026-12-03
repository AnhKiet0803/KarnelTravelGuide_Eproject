const API_BASE = (
  import.meta.env.VITE_API_URL ??
  import.meta.env.VITE_API_BASE_URL ??
  '/api'
).replace(/\/$/, '')

export class ApiError extends Error {
  constructor(message, status) {
    super(message)
    this.name = 'ApiError'
    this.status = status 
  }
}

export async function request(path, options = {}) {
  let response
  const token = localStorage.getItem('token')
  try {
    response = await fetch(`${API_BASE}${path}`, {
      ...options,
      credentials: 'include',
      headers: {
        'Content-Type': 'application/json',
        ...(token ? { Authorization: `Bearer ${token}` } : {}),
        ...options.headers,
      },
    })
  } catch {
    throw new ApiError('Cannot reach the server. Please try again later.', 0)
  }

  if (!response.ok) {
    let message = 'Something went wrong. Please try again.'
    try {
      const problem = await response.json()
      const first = problem?.errors && Object.values(problem.errors).flat()[0]
      message = first ?? problem?.message ?? problem?.detail ?? message
    } catch {

    }
    throw new ApiError(message, response.status)
  }

  const result = response.status === 204 ? null : await response.json()
  if (result && typeof result === 'object' && 'isSuccess' in result) {
    if (!result.isSuccess) {
      throw new ApiError(result.message || 'Operation failed.', response.status)
    }
    return result.data
  }
  return result
}
