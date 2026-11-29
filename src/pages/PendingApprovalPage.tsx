import { useTranslation } from 'react-i18next'
import { Footer } from '@/components/Footer'
import { LanguageSwitcher } from '@/components/LanguageSwitcher'
import { Button } from '@/components/ui'
import { useAssociation } from '@/lib/association'
import { supabase } from '@/lib/supabase'

export function PendingApprovalPage() {
  const { t } = useTranslation()
  const association = useAssociation()
  return (
    <div className="flex min-h-screen flex-col">
      <div className="flex justify-end p-4">
        <LanguageSwitcher />
      </div>
      <main className="mx-auto flex max-w-md flex-1 flex-col items-center justify-center gap-4 px-4 text-center">
        <img src={association.logoUrl} alt="" className="h-16 w-16 object-contain" />
        <h1 className="text-2xl font-bold">{t('pending.title')}</h1>
        <p className="text-slate-600">{t('pending.body')}</p>
        <Button variant="secondary" onClick={() => void supabase.auth.signOut()}>
          {t('nav.signOut')}
        </Button>
      </main>
      <Footer />
    </div>
  )
}
