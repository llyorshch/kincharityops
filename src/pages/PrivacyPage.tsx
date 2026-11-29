import { useTranslation } from 'react-i18next'
import { Link } from 'react-router'
import { Footer } from '@/components/Footer'
import { LanguageSwitcher } from '@/components/LanguageSwitcher'
import { Alert } from '@/components/ui'
import { useAssociation } from '@/lib/association'
import { usePrivacyPolicy } from '@/lib/privacy'

export function PrivacyPage() {
  const { t, i18n } = useTranslation()
  const association = useAssociation()
  const policy = usePrivacyPolicy()
  const texts = policy.data?.privacy_policy ?? {}
  const text = texts[i18n.resolvedLanguage ?? 'en'] ?? texts.en ?? Object.values(texts)[0]

  return (
    <div className="flex min-h-screen flex-col">
      <header className="flex items-center justify-between gap-2 border-b border-slate-200 bg-white px-4 py-2">
        <Link to="/" className="flex items-center gap-2">
          <img src={association.logoUrl} alt="" className="h-7 w-7 object-contain" />
          <span className="text-sm font-semibold">{association.shortName}</span>
        </Link>
        <LanguageSwitcher />
      </header>
      <main className="mx-auto w-full max-w-2xl flex-1 px-4 py-6">
        <h1 className="mb-1 text-lg font-semibold">{t('app.privacyPolicy')}</h1>
        <p className="mb-4 text-xs text-slate-500">
          {association.legalName}
          {policy.data && ` · ${t('privacySettings.version')} ${policy.data.privacy_policy_version}`}
        </p>
        {policy.error && <Alert tone="error">{t('app.error', { message: policy.error.message })}</Alert>}
        {policy.isLoading && <p className="text-sm">{t('app.loading')}</p>}
        {policy.data &&
          (text ? (
            <div className="text-sm leading-relaxed whitespace-pre-line text-slate-800">{text}</div>
          ) : (
            <Alert tone="info">{t('privacySettings.notPublished')}</Alert>
          ))}
      </main>
      <Footer />
    </div>
  )
}
