import { useQuery } from '@tanstack/react-query'
import { useEffect } from 'react'
import { useTranslation } from 'react-i18next'
import { Alert, Badge, Button } from '@/components/ui'
import { supabase } from '@/lib/supabase'

export interface EmailLogEntry {
  id: number
  kind: string
  status: 'sent' | 'failed' | 'captured'
  recipient: string
  locale: string
  subject: string | null
  error: string | null
  sent_at: string
}

const EMAIL_STATUS_STYLES: Record<EmailLogEntry['status'], string> = {
  sent: 'bg-emerald-50 text-emerald-800',
  failed: 'bg-red-50 text-red-800',
  captured: 'bg-sky-50 text-sky-800',
}

/** Recent e-mails of one kind sent to a member, with a preview of the captured (demo) ones. */
export function EmailHistory({
  memberId,
  kind,
  previewId,
  onPreview,
}: {
  memberId: string
  kind: 'welcome' | 'fee_reminder'
  previewId: number | null
  onPreview: (id: number | null) => void
}) {
  const { t, i18n } = useTranslation()
  const history = useQuery({
    queryKey: ['email-log', memberId, kind],
    queryFn: async () => {
      const { data, error } = await supabase
        .from('email_log')
        .select('id, kind, status, recipient, locale, subject, error, sent_at')
        .eq('member_id', memberId)
        .eq('kind', kind)
        .order('sent_at', { ascending: false })
        .limit(5)
      if (error) throw error
      return data as EmailLogEntry[]
    },
  })
  const dateTime = new Intl.DateTimeFormat(i18n.resolvedLanguage === 'ca-valencia' ? 'ca' : i18n.resolvedLanguage, {
    dateStyle: 'short',
    timeStyle: 'short',
  })

  return (
    <>
      {history.data && history.data.length > 0 && (
        <div className="flex flex-col gap-1 border-t border-slate-100 pt-2">
          <h3 className="text-[11px] font-medium text-slate-500">{t('email.history')}</h3>
          <ul className="flex flex-col gap-1">
            {history.data.map((entry) => (
              <li key={entry.id} className="flex flex-wrap items-center gap-1.5" title={entry.error ?? undefined}>
                <Badge className={EMAIL_STATUS_STYLES[entry.status]}>{t(`email.status.${entry.status}`)}</Badge>
                <span className="tabular-nums text-slate-600">{dateTime.format(new Date(entry.sent_at))}</span>
                <span className="text-slate-500">{entry.locale}</span>
                {entry.status === 'captured' && (
                  <Button variant="ghost" className="ml-auto" onClick={() => onPreview(entry.id)}>
                    {t('email.preview')}
                  </Button>
                )}
              </li>
            ))}
          </ul>
        </div>
      )}
      {previewId !== null && <EmailPreviewDialog logId={previewId} onClose={() => onPreview(null)} />}
    </>
  )
}

/** Shows a captured (not sent) e-mail exactly as the recipient would see it. */
export function EmailPreviewDialog({ logId, onClose }: { logId: number; onClose: () => void }) {
  const { t } = useTranslation()
  const entry = useQuery({
    queryKey: ['email-log-body', logId],
    queryFn: async () => {
      const { data, error } = await supabase
        .from('email_log')
        .select('recipient, subject, body_html, body_text')
        .eq('id', logId)
        .single()
      if (error) throw error
      return data as { recipient: string; subject: string | null; body_html: string | null; body_text: string | null }
    },
  })

  useEffect(() => {
    const onKey = (e: KeyboardEvent) => e.key === 'Escape' && onClose()
    window.addEventListener('keydown', onKey)
    return () => window.removeEventListener('keydown', onKey)
  }, [onClose])

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center bg-slate-900/40 p-4" onClick={onClose}>
      <div
        role="dialog"
        aria-modal="true"
        aria-labelledby="email-preview-title"
        className="flex max-h-full w-full max-w-2xl flex-col gap-2 rounded-lg bg-white p-3 shadow-xl"
        onClick={(e) => e.stopPropagation()}
      >
        <header className="flex items-start justify-between gap-2">
          <div className="flex flex-col gap-0.5 text-xs">
            <h2 id="email-preview-title" className="text-sm font-semibold">
              {entry.data?.subject ?? t('email.title')}
            </h2>
            {entry.data && <span className="text-slate-500">{t('email.previewTo', { email: entry.data.recipient })}</span>}
          </div>
          <Button variant="ghost" onClick={onClose} aria-label={t('app.close')}>
            ✕
          </Button>
        </header>
        <Alert tone="info">{t('email.captureNotice')}</Alert>
        {entry.isLoading && <p className="text-xs">{t('app.loading')}</p>}
        {entry.error && <Alert tone="error">{t('app.error', { message: entry.error.message })}</Alert>}
        {entry.data &&
          (entry.data.body_html ? (
            // Empty sandbox: no scripts, no same-origin access, no navigation.
            <iframe
              title={entry.data.subject ?? t('email.title')}
              sandbox=""
              srcDoc={entry.data.body_html}
              className="h-[60vh] w-full rounded border border-slate-200"
            />
          ) : (
            <pre className="max-h-[60vh] overflow-auto whitespace-pre-wrap rounded border border-slate-200 p-2 text-xs">
              {entry.data.body_text}
            </pre>
          ))}
      </div>
    </div>
  )
}
