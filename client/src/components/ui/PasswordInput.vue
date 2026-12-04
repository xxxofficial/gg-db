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
        :placeholder="placeholder ?? '••••••••'"
        :autocomplete="autocomplete"
        @input="$emit('update:modelValue', ($event.target as HTMLInputElement).value)"
      />
      <button type="button" class="eye" @click="visible = !visible">
        {{ visible ? 'Скрыть' : 'Показать' }}
      </button>
    </div>
  </label>
</template>

<style src="../../styles/auth-styles/password-input.css" scoped></style>
