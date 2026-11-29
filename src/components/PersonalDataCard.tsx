import { useMutation } from '@tanstack/react-query'
import { useState } from 'react'
import { useTranslation } from 'react-i18next'
import { useNavigate } from 'react-router'
import { Alert, Button, Card, Field, Input } from '@/components/ui'
import { useAuth } from '@/lib/auth'
import { useFormatters } from '@/lib/format'
import { erasePersonalData, exportPersonalData } from '@/lib/gdpr'
import { hasRole } from '@/lib/types'

/**
 * Data protection card for a member or contact: consent, export of all personal data (right of access and
 * portability, restricted users and above) and erasure (right to erasure, administrators only).
 */
export function PersonalDataCard({
  kind,
  id,
  number,
  consentAt,
  consentVersion,
  erased,
  linkedToMember,
}: {
  kind: 'member' | 'contact'
  id: string
  number: number
  consentAt: string | null
  consentVersion?: string | null
  erased?: boolean
  /** A contact that became a member is erased through its member. */
  linkedToMember?: boolean
}) {
  const { t } = useTranslation()
  const fmt = useFormatters()
  const navigate = useNavigate()
  const { profile } = useAuth()
  const canExport = hasRole(profile?.role, 'restricted')
  const canErase = hasRole(profile?.role, 'admin')
  const [confirming, setConfirming] = useState(false)
  const [typed, setTyped] = useState('')

  const exportData = useMutation({ mutationFn: () => exportPersonalData(kind, id, number) })
  const erase = useMutation({
    mutationFn: () => erasePersonalData(kind, id),
    onSuccess: () => navigate(kind === 'member' ? '/members' : '/contacts', { state: { erased: true } }),
  })

  return (
    <Card title={t('gdpr.cardTitle')}>
      <div className="flex flex-col gap-2 text-xs">
        <p className="text-slate-600">
          {consentAt
            ? t('gdpr.consentGiven', { date: fmt.date(consentAt), version: consentVersion ?? '—' })
            : t('gdpr.noConsent')}
        </p>
        {erased ? (
          <Alert tone="info">{t('gdpr.alreadyErased')}</Alert>
        ) : (
          <>
            {canExport ? (
              <div>
                <Button variant="secondary" onClick={() => exportData.mutate()} disabled={exportData.isPending}>
                  ⤓ {t('gdpr.export')}
                </Button>
                <p className="mt-1 text-[11px] text-slate-500">{t('gdpr.exportHint')}</p>
              </div>
            ) : (
              <p className="text-[11px] text-slate-500">{t('gdpr.exportRestricted')}</p>
            )}
            {exportData.error && <Alert tone="error">{t('app.error', { message: exportData.error.message })}</Alert>}

            {canErase &&
              (linkedToMember ? (
                <p className="text-[11px] text-slate-500">{t('gdpr.contactLinkedToMember')}</p>
              ) : confirming ? (
                <div className="flex flex-col gap-1.5 rounded-md border border-red-200 bg-red-50 p-2">
                  <p className="text-red-900">{t(kind === 'member' ? 'gdpr.eraseMemberWarning' : 'gdpr.eraseContactWarning')}</p>
                  <Field label={t('gdpr.typeNumber', { number })}>
                    <Input value={typed} onChange={(e) => setTyped(e.target.value)} inputMode="numeric" />
                  </Field>
                  <div className="flex gap-1.5">
                    <Button
                      variant="danger"
                      disabled={typed.trim() !== String(number) || erase.isPending}
                      onClick={() => erase.mutate()}
                    >
                      {t('gdpr.confirmErase')}
                    </Button>
                    <Button variant="secondary" onClick={() => setConfirming(false)}>
                      {t('app.cancel')}
                    </Button>
                  </div>
                </div>
              ) : (
                <div>
                  <Button variant="danger" onClick={() => setConfirming(true)}>
                    {t('gdpr.erase')}
                  </Button>
                </div>
              ))}
            {erase.error && <Alert tone="error">{t('app.error', { message: erase.error.message })}</Alert>}
          </>
        )}
      </div>
    </Card>
  )
}
