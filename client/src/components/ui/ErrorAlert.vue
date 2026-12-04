<script setup lang="ts">
defineProps<{ message: string }>()
</script>

<template>
  <p v-if="message" class="error">{{ message }}</p>
</template>

<style src="../../styles/auth-styles/error-alert.css" scoped></style>
