import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { useEffect, useState, type FormEvent } from 'react'
import { useTranslation } from 'react-i18next'
import { Link } from 'react-router'
import { Alert, Badge, Button, Card, Field, Input, PageHeader, Table, Td, Textarea } from '@/components/ui'
import { useAssociationSettings, type AssociationSettings } from '@/lib/association'
import { RECEIPTS_BUCKET } from '@/lib/fees'
import { useFormatters } from '@/lib/format'
import { LOCALES } from '@/lib/i18n'
import { supabase } from '@/lib/supabase'
import { SettingsNav } from './SettingsNav'

type PrivacyForm = Pick<
  AssociationSettings,
  'privacy_policy' | 'privacy_policy_version' | 'retention_contact_months' | 'retention_member_years' | 'fee_reminder_days'
> & { allowed_domains: string }

export function PrivacySettingsPage() {
  const { t } = useTranslation()
  const queryClient = useQueryClient()
  const settings = useAssociationSettings()
  const [form, setForm] = useState<PrivacyForm | null>(null)

  useEffect(() => {
    if (settings.data) {
      setForm({
        privacy_policy: settings.data.privacy_policy ?? {},
        privacy_policy_version: settings.data.privacy_policy_version,
        retention_contact_months: settings.data.retention_contact_months,
        retention_member_years: settings.data.retention_member_years,
        fee_reminder_days: settings.data.fee_reminder_days,
        allowed_domains: settings.data.allowed_email_domains.join(', '),
      })
    }
  }, [settings.data])

  const save = useMutation({
    mutationFn: async (f: PrivacyForm) => {
      const domains = f.allowed_domains
        .split(/[\s,;]+/)
        .map((d) => d.trim().toLowerCase().replace(/^@/, ''))
        .filter(Boolean)
      const { error } = await supabase
        .from('instance_settings')
        .update({
          privacy_policy: Object.fromEntries(
            Object.entries(f.privacy_policy).filter(([, text]) => text.trim() !== '').map(([k, v]) => [k, v.trim()]),
          ),
          privacy_policy_version: f.privacy_policy_version.trim() || 'v1',
          retention_contact_months: f.retention_contact_months || null,
          retention_member_years: f.retention_member_years || null,
          fee_reminder_days: f.fee_reminder_days,
          allowed_email_domains: domains,
        })
        .eq('id', true)
      if (error) throw error
    },
    onSuccess: () => {
      void queryClient.invalidateQueries({ queryKey: ['association-settings'] })
      void queryClient.invalidateQueries({ queryKey: ['privacy-policy'] })
      void queryClient.invalidateQueries({ queryKey: ['retention-candidates'] })
    },
  })

  function submit(e: FormEvent) {
    e.preventDefault()
    if (form) save.mutate(form)
  }

  const set = <K extends keyof PrivacyForm>(key: K, value: PrivacyForm[K]) => {
    save.reset()
    setForm((prev) => (prev ? { ...prev, [key]: value } : prev))
  }
  const numberOrNull = (v: string) => (v === '' ? null : Math.max(1, Number(v)))

  return (
    <section className="flex flex-col gap-3">
      <SettingsNav />
      <PageHeader title={t('privacySettings.title')} />
      {settings.error && <Alert tone="error">{t('app.error', { message: settings.error.message })}</Alert>}
      {form && (
        <form onSubmit={submit} className="grid gap-3 lg:grid-cols-3">
          <Card title={t('privacySettings.noticeTitle')} className="lg:col-span-2">
            <div className="flex flex-col gap-2">
              <p className="text-[11px] text-slate-500">
                {t('privacySettings.noticeHint')}{' '}
                <Link to="/privacy" target="_blank" className="text-brand hover:underline">
                  {t('privacySettings.viewPublic')}
                </Link>
              </p>
              {LOCALES.map((l) => (
                <Field key={l.code} label={l.label}>
                  <Textarea
                    rows={6}
                    value={form.privacy_policy[l.code] ?? ''}
                    onChange={(e) => set('privacy_policy', { ...form.privacy_policy, [l.code]: e.target.value })}
                  />
                </Field>
              ))}
              <Field label={t('privacySettings.version')} hint={t('privacySettings.versionHint')} className="max-w-48">
                <Input
                  required
                  value={form.privacy_policy_version}
                  onChange={(e) => set('privacy_policy_version', e.target.value)}
                />
              </Field>
            </div>
          </Card>

          <div className="flex flex-col gap-3">
            <Card title={t('privacySettings.retentionTitle')}>
              <div className="flex flex-col gap-2">
                <Field label={t('privacySettings.contactMonths')} hint={t('privacySettings.emptyDisables')}>
                  <Input
                    type="number"
                    min={1}
                    value={form.retention_contact_months ?? ''}
                    onChange={(e) => set('retention_contact_months', numberOrNull(e.target.value))}
                  />
                </Field>
                <Field label={t('privacySettings.memberYears')} hint={t('privacySettings.memberYearsHint')}>
                  <Input
                    type="number"
                    min={1}
                    value={form.retention_member_years ?? ''}
                    onChange={(e) => set('retention_member_years', numberOrNull(e.target.value))}
                  />
                </Field>
              </div>
            </Card>
            <Card title={t('privacySettings.signUpTitle')}>
              <Field label={t('privacySettings.allowedDomains')} hint={t('privacySettings.allowedDomainsHint')}>
                <Input
                  placeholder="example.org, example.com"
                  value={form.allowed_domains}
                  onChange={(e) => set('allowed_domains', e.target.value)}
                />
              </Field>
            </Card>
            <Card title={t('privacySettings.feesTitle')}>
              <Field label={t('privacySettings.reminderDays')} hint={t('privacySettings.reminderDaysHint')}>
                <Input
                  type="number"
                  min={0}
                  max={365}
                  required
                  value={form.fee_reminder_days}
                  onChange={(e) => set('fee_reminder_days', Number(e.target.value))}
                />
              </Field>
            </Card>
          </div>

          <div className="flex items-center gap-2 lg:col-span-3">
            <Button type="submit" disabled={save.isPending}>
              {t('app.save')}
            </Button>
            {save.isSuccess && <span className="text-xs text-emerald-700">{t('common.saved')}</span>}
            {save.error && <Alert tone="error">{t('app.error', { message: save.error.message })}</Alert>}
          </div>
        </form>
      )}
      <RetentionCard />
    </section>
  )
}

interface RetentionCandidate {
  kind: 'contact' | 'member'
  id: string
  number: number
  label: string
  since: string
}

function RetentionCard() {
  const { t } = useTranslation()
  const fmt = useFormatters()
  const queryClient = useQueryClient()
  const [confirming, setConfirming] = useState(false)
  const candidates = useQuery({
    queryKey: ['retention-candidates'],
    queryFn: async () => {
      const { data, error } = await supabase.rpc('retention_candidates')
      if (error) throw error
      return data as RetentionCandidate[]
    },
  })
  const apply = useMutation({
    mutationFn: async () => {
      const { data, error } = await supabase.rpc('apply_retention_policy')
      if (error) throw error
      const result = data as { contacts: number; members: number; receipt_paths: string[] }
      if (result.receipt_paths.length) await supabase.storage.from(RECEIPTS_BUCKET).remove(result.receipt_paths)
      return result
    },
    onSuccess: () => {
      setConfirming(false)
      for (const key of [['retention-candidates'], ['contacts'], ['members'], ['dashboard']]) {
        void queryClient.invalidateQueries({ queryKey: key })
      }
    },
  })

  return (
    <Card title={t('privacySettings.candidatesTitle')}>
      <div className="flex flex-col gap-2 text-xs">
        <p className="text-slate-600">{t('privacySettings.candidatesIntro')}</p>
        {apply.isSuccess && (
          <Alert tone="success">
            {t('privacySettings.applied', { contacts: apply.data.contacts, members: apply.data.members })}
          </Alert>
        )}
        {(candidates.error ?? apply.error) && (
          <Alert tone="error">{t('app.error', { message: (candidates.error ?? apply.error)!.message })}</Alert>
        )}
        {candidates.data?.length === 0 && <p className="text-slate-500">{t('privacySettings.noCandidates')}</p>}
        {candidates.data && candidates.data.length > 0 && (
          <>
            <Table columns={[t('privacySettings.type'), t('members.numberShort'), t('members.name'), t('privacySettings.since')]}>
              {candidates.data.map((c) => (
                <tr key={`${c.kind}-${c.id}`}>
                  <Td>
                    <Badge>{t(c.kind === 'member' ? 'privacySettings.memberLeft' : 'privacySettings.contactNotConverted')}</Badge>
                  </Td>
                  <Td className="tabular-nums">{c.number}</Td>
                  <Td>
                    <Link to={c.kind === 'member' ? `/members/${c.id}` : `/contacts/${c.id}`} className="hover:underline">
                      {c.label}
                    </Link>
                  </Td>
                  <Td>{fmt.date(c.since)}</Td>
                </tr>
              ))}
            </Table>
            {confirming ? (
              <div className="flex flex-wrap items-center gap-1.5 rounded-md border border-red-200 bg-red-50 p-2 text-red-900">
                {t('privacySettings.applyWarning', { count: candidates.data.length })}
                <Button variant="danger" onClick={() => apply.mutate()} disabled={apply.isPending}>
                  {t('privacySettings.confirmApply')}
                </Button>
                <Button variant="secondary" onClick={() => setConfirming(false)}>
                  {t('app.cancel')}
                </Button>
              </div>
            ) : (
              <div>
                <Button variant="danger" onClick={() => setConfirming(true)}>
                  {t('privacySettings.apply', { count: candidates.data.length })}
                </Button>
              </div>
            )}
          </>
        )}
      </div>
    </Card>
  )
}
