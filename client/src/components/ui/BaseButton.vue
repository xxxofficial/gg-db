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

<style src="../../styles/auth-styles/base-button.css" scoped></style>
