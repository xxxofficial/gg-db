const EMAIL_RE = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
const PASSWORD_MIN_LEN = 8;
const USERNAME_MIN_LEN = 3;

export function validateEmail(email: string): string | null {
  return EMAIL_RE.test(email.trim()) ? null : 'Введите корректный email'
}

export function validatePassword(password: string): string | null {
  return password.length >= PASSWORD_MIN_LEN ? null : 'Пароль должен быть не короче 8 символов'
}

export function validateUsername(username: string): string | null {
  return username.trim().length >= USERNAME_MIN_LEN ? null : 'Никнейм должен быть не короче 3 символов'
}

export function validatePasswordsMatch(password: string, confirm: string): string | null {
  return password === confirm ? null : 'Пароли не совпадают'
}
