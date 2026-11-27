<template>
  <header class="brand">
    <div class="logo">🏆 CyberHub </div>
    <p v-if="$slots.default" class="subtitle"><slot /></p>
  </header>
</template>

<style scoped>
.logo {
  font-size: 24px;
  font-weight: 700;
  text-align: center;
}

.subtitle {
  text-align: center;
  color: var(--muted);
  font-size: 14px;
  margin: 6px 0 24px;
}
</style>
