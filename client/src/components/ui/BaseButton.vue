<script setup lang="ts">
withDefaults(
  defineProps<{
    type?: 'button' | 'submit'
    loading?: boolean
  }>(),
  { type: 'button', loading: false },
)
</script>

<template>
  <button class="btn" :type="type" :disabled="loading">
    <slot />
  </button>
</template>

<style scoped>
.btn {
  margin-top: 6px;
  width: 100%;
  padding: 12px;
  border: none;
  border-radius: 8px;
  background: var(--accent);
  color: #fff;
  font-size: 15px;
  font-weight: 600;
  cursor: pointer;
  transition: background 0.2s;
}

.btn:hover:not(:disabled) {
  background: var(--accent-hover);
}

.btn:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}
</style>
