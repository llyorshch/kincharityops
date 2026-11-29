import { useTranslation } from 'react-i18next'

/** Intl locale for the current UI language. */
export function intlLocale(lng: string | undefined) {
  return lng === 'ca-valencia' ? 'ca-ES-valencia' : (lng ?? 'en')
}

export function useFormatters() {
  const { i18n } = useTranslation()
  const locale = intlLocale(i18n.resolvedLanguage)
  const date = new Intl.DateTimeFormat(locale, { dateStyle: 'short' })
  return {
    date: (value: string | null | undefined) => (value ? date.format(new Date(value)) : '—'),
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
