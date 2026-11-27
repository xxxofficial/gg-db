<script setup lang="ts">
import { useAuth } from '@/composables/useAuth'
import AppLogo from '@/components/AppLogo.vue'
import BaseButton from '@/components/ui/BaseButton.vue'

const { user, logout } = useAuth()
</script>

<template>
  <div class="card">
    <AppLogo />
    <h2>Добро пожаловать, {{ user?.username }}!</h2>
    <p class="email">{{ user?.email }}</p>
    <BaseButton @click="logout">Выйти</BaseButton>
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

h2 {
  text-align: center;
  margin: 20px 0 4px;
}

.email {
  text-align: center;
  color: var(--muted);
  font-size: 14px;
  margin: 0 0 20px;
}
</style>
