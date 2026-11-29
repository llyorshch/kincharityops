import i18n from 'i18next'
import LanguageDetector from 'i18next-browser-languagedetector'
import { initReactI18next } from 'react-i18next'
import caValencia from '@/locales/ca-valencia/common.json'
import en from '@/locales/en/common.json'
import es from '@/locales/es/common.json'
import { brand, type Locale } from './brand'

export const LOCALES: { code: Locale; label: string }[] = [
  { code: 'en', label: 'English' },
  { code: 'es', label: 'Español' },
  { code: 'ca-valencia', label: 'Valencià' },
]

/** Maps browser language tags (ca, ca-ES, ca-ES-valencia, es-ES, ...) to a supported locale. */
export function normalizeLocale(tag: string | undefined | null): Locale | undefined {
  if (!tag) return undefined
  const lower = tag.toLowerCase()
  if (lower.startsWith('ca') || lower.startsWith('va')) return 'ca-valencia'
  if (lower.startsWith('es')) return 'es'
  if (lower.startsWith('en')) return 'en'
  return undefined
}

void i18n
  .use(LanguageDetector)
  .use(initReactI18next)
  .init({
    resources: {
      en: { common: en },
      es: { common: es },
      'ca-valencia': { common: caValencia },
    },
    defaultNS: 'common',
    supportedLngs: LOCALES.map((l) => l.code),
    lowerCaseLng: true,
    fallbackLng: ['en'],
    detection: {
      order: ['localStorage', 'navigator'],
      caches: ['localStorage'],
      convertDetectedLanguage: (lng: string) => normalizeLocale(lng) ?? brand.defaultLocale,
    },
    interpolation: { escapeValue: false },
  })

i18n.on('languageChanged', (lng) => {
  document.documentElement.lang = lng === 'ca-valencia' ? 'ca-ES-valencia' : lng
})

export default i18n
