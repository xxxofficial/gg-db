<template>
  <header class="brand">
    <div class="logo">🏆 CyberHub </div>
    <p v-if="$slots.default" class="subtitle"><slot /></p>
  </header>
</template>

<style src="../styles/auth-styles/app-logo.css" scoped></style>
