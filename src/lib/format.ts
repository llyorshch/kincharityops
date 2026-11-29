import { useTranslation } from 'react-i18next'

/** Intl locale for the current UI language. */
export function intlLocale(lng: string | undefined) {
  return lng === 'ca-valencia' ? 'ca-ES-valencia' : (lng ?? 'en')
}

export function useFormatters() {
  const { i18n } = useTranslation()
  const locale = intlLocale(i18n.resolvedLanguage)
  const date = new Intl.DateTimeFormat(locale, { dateStyle: 'short' })
  const dateTime = new Intl.DateTimeFormat(locale, { dateStyle: 'short', timeStyle: 'short' })
  const money = new Intl.NumberFormat(locale, { style: 'currency', currency: 'EUR' })
  return {
    date: (value: string | null | undefined) => (value ? date.format(new Date(value)) : '—'),
    dateTime: (value: string | null | undefined) => (value ? dateTime.format(new Date(value)) : '—'),
    money: (value: number | string | null | undefined) =>
      value === null || value === undefined || value === '' ? '—' : money.format(Number(value)),
    /** Picks the translation of a catalog text stored as {"en": ..., "es": ..., "ca-valencia": ...}. */
    localized: (value: Record<string, string> | null | undefined) =>
      value ? (value[i18n.resolvedLanguage ?? 'en'] ?? value.en ?? Object.values(value)[0] ?? '') : '',
  }
}

/** Escapes characters with special meaning in PostgREST `or=(...)` filters and ILIKE patterns. */
export function searchTerm(raw: string) {
  return raw.trim().replace(/[%_,()\\*]/g, ' ').replace(/\s+/g, ' ')
}

export const today = () => new Date().toISOString().slice(0, 10)

/** Adds calendar months to an ISO date (YYYY-MM-DD); the day is clamped to the end of shorter months. */
export function addMonths(isoDate: string, months: number) {
  const [y, m, d] = isoDate.split('-').map(Number)
  const target = new Date(Date.UTC(y, m - 1 + months, 1))
  const lastDay = new Date(Date.UTC(target.getUTCFullYear(), target.getUTCMonth() + 1, 0)).getUTCDate()
  target.setUTCDate(Math.min(d, lastDay))
  return target.toISOString().slice(0, 10)
}

/** Whole days from today to an ISO date (negative when it is in the past). */
export function daysUntil(isoDate: string) {
  return Math.round((Date.parse(isoDate) - Date.parse(today())) / 86400000)
}
