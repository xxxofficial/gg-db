<script setup lang="ts">
import { ref } from 'vue'

defineProps<{
  modelValue: string
  label: string
  placeholder?: string
  autocomplete?: string
}>()

defineEmits<{ 'update:modelValue': [value: string] }>()

const visible = ref(false)
</script>

<template>
  <label class="field">
    {{ label }}
    <div class="wrap">
      <input
        :value="modelValue"
        :type="visible ? 'text' : 'password'"
        :placeholder="placeholder ?? '••••••'"
        :autocomplete="autocomplete"
        @input="$emit('update:modelValue', ($event.target as HTMLInputElement).value)"
      />
      <button type="button" class="eye" @click="visible = !visible">
        {{ visible ? 'Скрыть' : 'Показать' }}
      </button>
    </div>
  </label>
</template>

<style scoped>
.field {
  display: flex;
  flex-direction: column;
  gap: 6px;
  font-size: 13px;
  color: var(--label);
}

.wrap {
  position: relative;
}

input {
  width: 100%;
  padding: 11px 90px 11px 12px;
  border-radius: 8px;
  border: 1px solid var(--border);
  background: var(--field);
  color: #fff;
  font-size: 15px;
  outline: none;
}

input:focus {
  border-color: var(--accent);
}

.eye {
  position: absolute;
  right: 6px;
  top: 50%;
  transform: translateY(-50%);
  background: transparent;
  border: none;
  color: var(--accent-soft);
  font-size: 12px;
  cursor: pointer;
}
</style>
