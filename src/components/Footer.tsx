import { useTranslation } from 'react-i18next'
import { brand } from '@/lib/brand'

export function Footer() {
  const { t } = useTranslation()
  return (
    <footer className="mt-auto flex flex-wrap items-center justify-center gap-4 border-t border-slate-200 py-2 text-[11px] text-slate-500">
      {brand.privacyPolicyUrl && (
        <a className="hover:underline" href={brand.privacyPolicyUrl} target="_blank" rel="noreferrer">
          {t('app.privacyPolicy')}
        </a>
      )}
      {brand.showPoweredBy && (
        <a className="hover:underline" href="https://github.com/llyorshch/kincharityops" target="_blank" rel="noreferrer">
          {t('app.poweredBy')}
        </a>
      )}
    </footer>
  )
}
