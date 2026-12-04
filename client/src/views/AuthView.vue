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

<style src="../styles/view-styles/auth-view.css" scoped></style>
