<script setup lang="ts">
import { useAuth } from '@/composables/useAuth'
import AuthView from '@/views/AuthView.vue'
import WelcomeView from '@/views/WelcomeView.vue'

const { isAuthorized } = useAuth()
</script>

<template>
  <div class="page">
    <WelcomeView v-if="isAuthorized" />
    <AuthView v-else />
  </div>
</template>

<style scoped>
.page {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 16px;
  background: radial-gradient(circle at 20% 20%, #2a1f5c 0%, #0f1220 60%);
}
</style>
