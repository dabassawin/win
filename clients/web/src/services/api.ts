// API service layer — functions that call the backend.

const API_BASE = '/api'

/**
 * Check the health of the backend API.
 */
export async function checkHealth(): Promise<{ status: string; service: string; timestamp: string }> {
  const response = await fetch(`${API_BASE}/health`)
  if (!response.ok) {
    throw new Error(`Health check failed: ${response.statusText}`)
  }
  return response.json()
}
