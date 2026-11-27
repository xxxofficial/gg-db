<script setup lang="ts">
import { reactive, ref } from 'vue'
import { useAuth } from '@/composables/useAuth'
import { validateEmail, validatePassword } from '@/utils/validators'
import BaseInput from '@/components/ui/BaseInput.vue'
import PasswordInput from '@/components/ui/PasswordInput.vue'
import BaseButton from '@/components/ui/BaseButton.vue'
import ErrorAlert from '@/components/ui/ErrorAlert.vue'

const { login } = useAuth()

const form = reactive({ email: '', password: '' })
const loading = ref(false)
const error = ref('')

async function submit(): Promise<void> {
  error.value =
    validateEmail(form.email) ?? validatePassword(form.password) ?? ''
  if (error.value) return

  loading.value = true
  try {
    await login({ email: form.email.trim(), password: form.password })
  } catch (e) {
    error.value = e instanceof Error ? e.message : 'Неизвестная ошибка'
  } finally {
    loading.value = false
  }
}
</script>

<template>
  <form novalidate @submit.prevent="submit">
    <BaseInput v-model="form.email" label="Email" type="email" autocomplete="email" placeholder="you@example.com" />
    <PasswordInput v-model="form.password" label="Пароль" autocomplete="current-password" />
    <ErrorAlert :message="error" />
    <BaseButton type="submit" :loading="loading">
      {{ loading ? 'Подождите...' : 'Войти' }}
    </BaseButton>
  </form>
</template>

<style scoped>
form {
  display: flex;
  flex-direction: column;
  gap: 14px;
}
</style>
