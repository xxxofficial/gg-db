import { computed, ref } from 'vue'
import { authApi } from '@/api/auth'
import { storage } from '@/utils/storage'
import type { AuthResponse, LoginPayload, RegisterPayload, User } from '@/types/auth'

// Состояние модульное — общее для всех компонентов (простой "стор" без Pinia)
const token = ref<string | null>(storage.getToken())
const user = ref<User | null>(storage.getUser())

const isAuthorized = computed(() => !!token.value && !!user.value)

function setSession(auth: AuthResponse): void {
  storage.save(auth.token, auth.user)
  token.value = auth.token
  user.value = auth.user
}

async function login(payload: LoginPayload): Promise<void> {
  setSession(await authApi.login(payload))
}

async function register(payload: RegisterPayload): Promise<void> {
  setSession(await authApi.register(payload))
}

function logout(): void {
  storage.clear()
  token.value = null
  user.value = null
}

export function useAuth() {
  return { token, user, isAuthorized, login, register, logout }
}
