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

<style src="../styles/view-styles/welcome-view.css" scoped></style>
