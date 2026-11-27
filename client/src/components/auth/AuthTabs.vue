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

<style scoped>
.tabs {
  display: flex;
  background: var(--field);
  border-radius: 10px;
  padding: 4px;
  margin-bottom: 20px;
}

button {
  flex: 1;
  border: none;
  background: transparent;
  color: var(--muted);
  padding: 10px;
  border-radius: 8px;
  font-size: 14px;
  cursor: pointer;
  transition: all 0.2s;
}

button.active {
  background: var(--accent);
  color: #fff;
}
</style>
