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
</style>
