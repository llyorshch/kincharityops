import { useTranslation } from 'react-i18next'
import { useAuth } from '@/lib/auth'
import { LOCALES } from '@/lib/i18n'
import { supabase } from '@/lib/supabase'

export function LanguageSwitcher() {
  const { t, i18n } = useTranslation()
  const { session } = useAuth()

  async function change(locale: string) {
    await i18n.changeLanguage(locale)
    if (session) await supabase.from('profiles').update({ locale }).eq('id', session.user.id)
  }

  return (
    <label className="inline-flex items-center gap-2 text-xs">
      <span className="sr-only">{t('app.language')}</span>
      <select
        className="rounded-md border border-slate-300 bg-white px-1.5 py-0.5 text-xs"
        value={i18n.resolvedLanguage}
        onChange={(e) => void change(e.target.value)}
        aria-label={t('app.language')}
      >
        {LOCALES.map((l) => (
          <option key={l.code} value={l.code}>
            {l.label}
          </option>
        ))}
      </select>
    </label>
  )
}
