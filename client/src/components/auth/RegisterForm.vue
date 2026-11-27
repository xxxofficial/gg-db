<script setup lang="ts">
import { reactive, ref } from 'vue'
import { useAuth } from '@/composables/useAuth'
import {
  validateEmail,
  validatePassword,
  validatePasswordsMatch,
  validateUsername,
} from '@/utils/validators'
import BaseInput from '@/components/ui/BaseInput.vue'
import PasswordInput from '@/components/ui/PasswordInput.vue'
import BaseButton from '@/components/ui/BaseButton.vue'
import ErrorAlert from '@/components/ui/ErrorAlert.vue'

const { register } = useAuth()

const form = reactive({ username: '', email: '', password: '', confirmPassword: '' })
const loading = ref(false)
const error = ref('')

async function submit(): Promise<void> {
  error.value =
    validateUsername(form.username) ??
    validateEmail(form.email) ??
    validatePassword(form.password) ??
    validatePasswordsMatch(form.password, form.confirmPassword) ??
    ''
  if (error.value) return

  loading.value = true
  try {
    await register({
      username: form.username.trim(),
      email: form.email.trim(),
      password: form.password,
    })
  } catch (e) {
    error.value = e instanceof Error ? e.message : 'Неизвестная ошибка'
  } finally {
    loading.value = false
  }
}
</script>

<template>
  <form novalidate @submit.prevent="submit">
    <BaseInput v-model="form.username" label="Никнейм" autocomplete="username" placeholder="ProPlayer" />
    <BaseInput v-model="form.email" label="Email" type="email" autocomplete="email" placeholder="you@example.com" />
    <PasswordInput v-model="form.password" label="Пароль" autocomplete="new-password" />
    <PasswordInput v-model="form.confirmPassword" label="Повторите пароль" autocomplete="new-password" />
    <ErrorAlert :message="error" />
    <BaseButton type="submit" :loading="loading">
      {{ loading ? 'Подождите...' : 'Создать аккаунт' }}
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
