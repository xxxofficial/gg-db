const EMAIL_RE = /^[^\s@]+@[^\s@]+\.[^\s@]+$/

export function validateEmail(email: string): string | null {
  return EMAIL_RE.test(email.trim()) ? null : 'Введите корректный email'
}

export function validatePassword(password: string): string | null {
  return password.length >= 6 ? null : 'Пароль должен быть не короче 6 символов'
}

export function validateUsername(username: string): string | null {
  return username.trim().length >= 3 ? null : 'Никнейм должен быть не короче 3 символов'
}

export function validatePasswordsMatch(password: string, confirm: string): string | null {
  return password === confirm ? null : 'Пароли не совпадают'
}
