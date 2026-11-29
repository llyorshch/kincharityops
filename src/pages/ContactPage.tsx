import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { useEffect, useState, type FormEvent } from 'react'
import { useTranslation } from 'react-i18next'
import { Link, useNavigate, useParams } from 'react-router'
import { Alert, Button, ButtonLink, Card, Checkbox, Field, Input, PageHeader, Select, Textarea } from '@/components/ui'
import { DuplicateWarning } from '@/components/DuplicateWarning'
import { PersonalDataCard } from '@/components/PersonalDataCard'
import { useAuth } from '@/lib/auth'
import { supabase } from '@/lib/supabase'
import { CHANNELS, CONTACT_STATUSES, hasRole, type Channel, type ContactStatus } from '@/lib/types'

interface ContactRecord {
  id: string
  contact_number: number
  contacted_on: string
  full_name: string
  email: string | null
  phone: string | null
  entry_channel: Channel
  responded: boolean
  response_channel: Channel | null
  responded_on: string | null
  status: ContactStatus
  discard_reason: string | null
  member_id: string | null
  gdpr_consent_at: string | null
}

type FormState = Omit<ContactRecord, 'id' | 'contact_number' | 'member_id'>

export function ContactPage() {
  const { id } = useParams()
  const { t } = useTranslation()
  const navigate = useNavigate()
  const queryClient = useQueryClient()
  const { profile } = useAuth()
  const canReadPrivate = hasRole(profile?.role, 'restricted')
  const [form, setForm] = useState<FormState | null>(null)
  const [message, setMessage] = useState('')
  const [saved, setSaved] = useState(false)
  const [confirmDelete, setConfirmDelete] = useState(false)

  const contact = useQuery({
    queryKey: ['contact', id],
    queryFn: async () => {
      const { data, error } = await supabase.from('contacts').select('*').eq('id', id!).maybeSingle()
      if (error) throw error
      let privateMessage = ''
      if (data && canReadPrivate) {
        const { data: p } = await supabase.from('contact_private').select('message').eq('contact_id', id!).maybeSingle()
        privateMessage = p?.message ?? ''
      }
      return data ? { contact: data as ContactRecord, message: privateMessage } : null
    },
  })

  useEffect(() => {
    if (contact.data) {
      const { id: _id, contact_number: _n, member_id: _m, ...rest } = contact.data.contact
      setForm(rest)
      setMessage(contact.data.message)
    }
  }, [contact.data])

  const save = useMutation({
    mutationFn: async () => {
      const f = form!
      const { error } = await supabase
        .from('contacts')
        .update({
          contacted_on: f.contacted_on,
          full_name: f.full_name.trim(),
          email: f.email?.trim() || null,
          phone: f.phone?.trim() || null,
          entry_channel: f.entry_channel,
          responded: f.responded,
          response_channel: f.responded ? f.response_channel : null,
          responded_on: f.responded ? f.responded_on || null : null,
          status: f.status,
          discard_reason: f.status === 'discarded' ? f.discard_reason?.trim() || null : null,
          gdpr_consent_at: f.gdpr_consent_at,
        })
        .eq('id', id!)
      if (error) throw error
      if (canReadPrivate) {
        const { error: e2 } = await supabase.from('contact_private').upsert({ contact_id: id!, message: message.trim() || null })
        if (e2) throw e2
      }
    },
    onSuccess: () => {
      setSaved(true)
      void queryClient.invalidateQueries({ queryKey: ['contacts'] })
      void queryClient.invalidateQueries({ queryKey: ['contact', id] })
    },
  })

  const remove = useMutation({
    mutationFn: async () => {
      const { error } = await supabase.from('contacts').delete().eq('id', id!)
      if (error) throw error
    },
    onSuccess: () => {
      void queryClient.invalidateQueries({ queryKey: ['contacts'] })
      void queryClient.invalidateQueries({ queryKey: ['dashboard'] })
      navigate('/contacts', { state: { deleted: true } })
    },
  })

  if (contact.isLoading || (contact.data && !form)) return <p className="text-xs">{t('app.loading')}</p>
  if (contact.error) return <Alert tone="error">{t('app.error', { message: contact.error.message })}</Alert>
  if (!contact.data || !form) return <Alert tone="warning">{t('contacts.notFound')}</Alert>

  const c = contact.data.contact
  const set = <K extends keyof FormState>(key: K, value: FormState[K]) => {
    setSaved(false)
    setForm((prev) => (prev ? { ...prev, [key]: value } : prev))
  }
  const isConverted = c.member_id !== null

  function submit(e: FormEvent) {
    e.preventDefault()
    save.mutate()
  }

  return (
    <section className="flex flex-col gap-3">
      <PageHeader
        title={`${t('contacts.number')} ${c.contact_number} · ${c.full_name}`}
        back={{ to: '/contacts', label: t('contacts.title') }}
        actions={
          isConverted && (
            <ButtonLink variant="secondary" to={`/members/${c.member_id}`}>
              {t('contacts.viewMember')}
            </ButtonLink>
          )
        }
      />
      {saved && <Alert tone="success">{t('common.saved')}</Alert>}
      {save.error && <Alert tone="error">{t('app.error', { message: save.error.message })}</Alert>}

      <form onSubmit={submit} className="grid gap-3 lg:grid-cols-3">
        <Card title={t('contacts.details')} className="lg:col-span-2">
          <div className="grid gap-2 sm:grid-cols-4">
            <Field label={t('contacts.name')} className="sm:col-span-2">
              <Input required value={form.full_name} onChange={(e) => set('full_name', e.target.value)} />
            </Field>
            <Field label={t('contacts.date')}>
              <Input type="date" required value={form.contacted_on} onChange={(e) => set('contacted_on', e.target.value)} />
            </Field>
            <Field label={t('contacts.channel')}>
              <Select value={form.entry_channel} onChange={(e) => set('entry_channel', e.target.value as Channel)}>
                {CHANNELS.map((ch) => (
                  <option key={ch} value={ch}>
                    {t(`enums.channel.${ch}`)}
                  </option>
                ))}
              </Select>
            </Field>
            <Field label={t('contacts.email')} className="sm:col-span-2">
              <Input type="email" value={form.email ?? ''} onChange={(e) => set('email', e.target.value)} />
            </Field>
            <Field label={t('contacts.phone')}>
              <Input type="tel" value={form.phone ?? ''} onChange={(e) => set('phone', e.target.value)} />
            </Field>
            <div />
            {!isConverted && (
              <div className="sm:col-span-4">
                <DuplicateWarning name={form.full_name} email={form.email} phone={form.phone} excludeContactId={c.id} />
              </div>
            )}
            {canReadPrivate ? (
              <Field label={t('contacts.message')} hint={t('members.privateDataHint')} className="sm:col-span-4">
                <Textarea value={message} onChange={(e) => setMessage(e.target.value)} />
              </Field>
            ) : (
              <div className="sm:col-span-4">
                <Alert tone="info">{t('contacts.messageRestricted')}</Alert>
              </div>
            )}
            <div className="sm:col-span-4">
              <Checkbox
                label={t('common.gdprConsent')}
                checked={form.gdpr_consent_at !== null}
                onChange={(e) => set('gdpr_consent_at', e.target.checked ? new Date().toISOString() : null)}
              />
            </div>
          </div>
        </Card>

        <Card title={t('contacts.followUp')}>
          <div className="flex flex-col gap-2">
            <Field label={t('contacts.status')}>
              <Select
                value={form.status}
                disabled={isConverted}
                onChange={(e) => set('status', e.target.value as ContactStatus)}
              >
                {CONTACT_STATUSES.filter((s) => s !== 'converted' || isConverted).map((s) => (
                  <option key={s} value={s}>
                    {t(`enums.contactStatus.${s}`)}
                  </option>
                ))}
              </Select>
            </Field>
            {form.status === 'discarded' && (
              <Field label={t('contacts.discardReason')}>
                <Input value={form.discard_reason ?? ''} onChange={(e) => set('discard_reason', e.target.value)} />
              </Field>
            )}
            <Checkbox label={t('contacts.responded')} checked={form.responded} onChange={(e) => set('responded', e.target.checked)} />
            {form.responded && (
              <>
                <Field label={t('contacts.responseChannel')}>
                  <Select
                    value={form.response_channel ?? ''}
                    onChange={(e) => set('response_channel', (e.target.value || null) as Channel | null)}
                  >
                    <option value="">—</option>
                    {CHANNELS.map((ch) => (
                      <option key={ch} value={ch}>
                        {t(`enums.channel.${ch}`)}
                      </option>
                    ))}
                  </Select>
                </Field>
                <Field label={t('contacts.respondedOn')}>
                  <Input type="date" value={form.responded_on ?? ''} onChange={(e) => set('responded_on', e.target.value)} />
                </Field>
              </>
            )}
            {isConverted && (
              <p className="text-[11px] text-slate-500">
                {t('contacts.convertedHint')}{' '}
                <Link to={`/members/${c.member_id}`} className="text-brand hover:underline">
                  {t('contacts.viewMember')}
                </Link>
              </p>
            )}
          </div>
        </Card>

        <div className="flex flex-wrap items-center gap-1.5 lg:col-span-3">
          <Button type="submit" disabled={save.isPending}>
            {t('app.save')}
          </Button>
          <ButtonLink variant="secondary" to="/contacts">
            {t('app.cancel')}
          </ButtonLink>
          <span className="ml-auto flex items-center gap-1.5 text-xs">
            {confirmDelete ? (
              <>
                {isConverted ? t('contacts.deleteConvertedWarning') : t('contacts.deleteWarning')}
                <Button variant="danger" onClick={() => remove.mutate()} disabled={remove.isPending}>
                  {t('common.confirmDelete')}
                </Button>
                <Button variant="secondary" onClick={() => setConfirmDelete(false)}>
                  {t('app.cancel')}
                </Button>
              </>
            ) : (
              <Button variant="danger" onClick={() => setConfirmDelete(true)}>
                {t('common.delete')}
              </Button>
            )}
          </span>
        </div>
        {remove.error && (
          <div className="lg:col-span-3">
            <Alert tone="error">{t('app.error', { message: remove.error.message })}</Alert>
          </div>
        )}
      </form>
      <div className="grid gap-3 lg:grid-cols-3">
        <PersonalDataCard
          kind="contact"
          id={c.id}
          number={c.contact_number}
          consentAt={c.gdpr_consent_at}
          linkedToMember={isConverted}
        />
      </div>
    </section>
  )
}
