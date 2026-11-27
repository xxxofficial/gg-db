<script setup lang="ts">
import { ref } from 'vue'
import type { AuthMode } from '@/types/auth'
import AppLogo from '@/components/AppLogo.vue'
import AuthTabs from '@/components/auth/AuthTabs.vue'
import LoginForm from '@/components/auth/LoginForm.vue'
import RegisterForm from '@/components/auth/RegisterForm.vue'

const mode = ref<AuthMode>('login')
</script>

<template>
  <div class="card">
    <AppLogo>Платформа для организации киберспортивных турниров</AppLogo>

    <AuthTabs v-model="mode" />

    <!-- :key сбрасывает состояние формы при переключении вкладки -->
    <LoginForm v-if="mode === 'login'" key="login" />
    <RegisterForm v-else key="register" />

    <p class="switch">
      <template v-if="mode === 'register'">
        Уже есть аккаунт?
        <a href="#" @click.prevent="mode = 'login'">Войти</a>
      </template>
      <template v-else>
        Нет аккаунта?
        <a href="#" @click.prevent="mode = 'register'">Зарегистрироваться</a>
      </template>
    </p>
  </div>
</template>

<style scoped>
.card {
  width: 100%;
  max-width: 420px;
  background: var(--card);
  border: 1px solid var(--border);
  border-radius: 16px;
  padding: 32px 28px;
  box-shadow: 0 20px 50px rgba(0, 0, 0, 0.45);
}

.switch {
  text-align: center;
  font-size: 13px;
  color: var(--muted);
  margin: 18px 0 0;
}

.switch a {
  color: var(--accent-soft);
  text-decoration: none;
}
</style>
