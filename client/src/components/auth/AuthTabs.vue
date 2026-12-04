<script setup lang="ts">
import type { AuthMode } from '@/types/auth'

defineProps<{ modelValue: AuthMode }>()
defineEmits<{ 'update:modelValue': [mode: AuthMode] }>()
</script>

<template>
  <div class="tabs">
    <button
      type="button"
      :class="{ active: modelValue === 'login' }"
      @click="$emit('update:modelValue', 'login')"
    >
      Вход
    </button>
    <button
      type="button"
      :class="{ active: modelValue === 'register' }"
      @click="$emit('update:modelValue', 'register')"
    >
      Регистрация
    </button>
  </div>
</template>

<style src="../../styles/auth-styles/auth-tabs.css" scoped>
</style>
