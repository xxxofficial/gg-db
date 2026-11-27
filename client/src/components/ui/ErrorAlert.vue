<script setup lang="ts">
defineProps<{ message: string }>()
</script>

<template>
  <p v-if="message" class="error">{{ message }}</p>
</template>

<style scoped>
.error {
  margin: 0;
  padding: 10px 12px;
  background: rgba(231, 76, 60, 0.15);
  border: 1px solid rgba(231, 76, 60, 0.5);
  color: var(--danger);
  border-radius: 8px;
  font-size: 13px;
}
</style>
