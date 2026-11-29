import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { useEffect, useState, type FormEvent } from 'react'
import { useTranslation } from 'react-i18next'
import { useNavigate, useParams, useSearchParams } from 'react-router'
import { MemberPicker, type MemberOption } from '@/components/MemberPicker'
import { Alert, Button, ButtonLink, Card, Checkbox, Field, Input, PageHeader, Select, Textarea } from '@/components/ui'
import { useAuth } from '@/lib/auth'
import { selectable, useReferralBodies, useTags } from '@/lib/catalogs'
import { today, useFormatters } from '@/lib/format'
import { supabase } from '@/lib/supabase'
import { ASSISTANCE_CHANNELS, hasRole, SEXES, type AssistanceRecord, type Channel, type Sex } from '@/lib/types'

type FormState = Omit<AssistanceRecord, 'id' | 'member_id' | 'contact_id'> & {
  member: MemberOption | null
  tagIds: string[]
  referralIds: string[]
  procedures: string
  confidential_notes: string
}

const EMPTY: FormState = {
  occurred_on: today(),
  person_name: '',
  sex: 'female',
  channels: ['phone'],
  info_membership: false,
  info_social_action: false,
  info_activities: false,
  title_information: false,
  title_processing: false,
  member: null,
  tagIds: [],
  referralIds: [],
  procedures: '',
  confidential_notes: '',
}

const toggle = <T,>(list: T[], value: T) => (list.includes(value) ? list.filter((v) => v !== value) : [...list, value])

export function AssistanceRecordPage() {
  const { id } = useParams()
  const isNew = id === undefined
  const [params] = useSearchParams()
  const { t } = useTranslation()
  const fmt = useFormatters()
  const navigate = useNavigate()
  const queryClient = useQueryClient()
  const { profile } = useAuth()
  const canReadPrivate = hasRole(profile?.role, 'restricted')
  const tags = useTags()
  const referrals = useReferralBodies()
  const [form, setForm] = useState<FormState>(EMPTY)
  const [linkMode, setLinkMode] = useState<'member' | 'person'>('member')
  const [confirmDelete, setConfirmDelete] = useState(false)

  // Pre-select a member when coming from a member page.
  const presetMemberId = params.get('member')
  const presetMember = useQuery({
    queryKey: ['member-option', presetMemberId],
    enabled: isNew && !!presetMemberId,
    queryFn: async () => {
      const { data, error } = await supabase
        .from('members')
        .select('id, member_number, first_name, last_name')
        .eq('id', presetMemberId!)
        .single()
      if (error) throw error
      return data as MemberOption
    },
  })
  useEffect(() => {
    if (presetMember.data) setForm((f) => ({ ...f, member: presetMember.data }))
  }, [presetMember.data])

  const record = useQuery({
    queryKey: ['assistance-record', id],
    enabled: !isNew,
    queryFn: async () => {
      const { data, error } = await supabase
        .from('assistance_records')
        .select(
          `*, member:members(id, member_number, first_name, last_name),
           assistance_record_tags(tag_id), assistance_record_referrals(referral_body_id)`,
        )
        .eq('id', id!)
        .maybeSingle()
      if (error) throw error
      if (!data) return null
      let privateData = { procedures: '', confidential_notes: '' }
      if (canReadPrivate) {
        const { data: p } = await supabase
          .from('assistance_record_private')
          .select('procedures, confidential_notes')
          .eq('record_id', id!)
          .maybeSingle()
        if (p) privateData = { procedures: p.procedures ?? '', confidential_notes: p.confidential_notes ?? '' }
      }
      return { ...data, ...privateData }
    },
  })

  useEffect(() => {
    const r = record.data
    if (!r) return
    setForm({
      occurred_on: r.occurred_on,
      person_name: r.person_name ?? '',
      sex: r.sex,
      channels: r.channels,
      info_membership: r.info_membership,
      info_social_action: r.info_social_action,
      info_activities: r.info_activities,
      title_information: r.title_information,
      title_processing: r.title_processing,
      member: r.member,
      tagIds: r.assistance_record_tags.map((x: { tag_id: string }) => x.tag_id),
      referralIds: r.assistance_record_referrals.map((x: { referral_body_id: string }) => x.referral_body_id),
      procedures: r.procedures,
      confidential_notes: r.confidential_notes,
    })
    setLinkMode(r.member ? 'member' : 'person')
  }, [record.data])

  const save = useMutation({
    mutationFn: async () => {
      const payload = {
        occurred_on: form.occurred_on,
        member_id: linkMode === 'member' ? (form.member?.id ?? null) : null,
        person_name: linkMode === 'person' ? form.person_name || null : null,
        sex: form.sex,
        channels: form.channels,
        info_membership: form.info_membership,
        info_social_action: form.info_social_action,
        info_activities: form.info_activities,
        title_information: form.title_information,
        title_processing: form.title_processing,
      }
      let recordId = id
      if (isNew) {
        const { data, error } = await supabase.from('assistance_records').insert(payload).select('id').single()
        if (error) throw error
        recordId = data.id as string
      } else {
        const { error } = await supabase.from('assistance_records').update(payload).eq('id', id!)
        if (error) throw error
        // Replace tags and referrals.
        const del1 = await supabase.from('assistance_record_tags').delete().eq('record_id', id!)
        if (del1.error) throw del1.error
        const del2 = await supabase.from('assistance_record_referrals').delete().eq('record_id', id!)
        if (del2.error) throw del2.error
      }
      if (form.referralIds.length) {
        const { error } = await supabase
          .from('assistance_record_referrals')
          .insert(form.referralIds.map((referral_body_id) => ({ record_id: recordId, referral_body_id })))
        if (error) throw error
      }
      const hasPrivate = form.procedures.trim() || form.confidential_notes.trim()
      if (isNew && hasPrivate) {
        const { error } = await supabase.from('assistance_record_private').insert({
          record_id: recordId,
          procedures: form.procedures || null,
          confidential_notes: form.confidential_notes || null,
        })
        if (error) throw error
      } else if (!isNew && canReadPrivate) {
        const { error } = await supabase.from('assistance_record_private').upsert({
          record_id: recordId,
          procedures: form.procedures || null,
          confidential_notes: form.confidential_notes || null,
        })
        if (error) throw error
      }
      // Tags last: a sensitive tag may hide the record from users without restricted access.
      if (form.tagIds.length) {
        const { error } = await supabase
          .from('assistance_record_tags')
          .insert(form.tagIds.map((tag_id) => ({ record_id: recordId, tag_id })))
        if (error) throw error
      }
      return recordId!
    },
    onSuccess: () => {
      void queryClient.invalidateQueries({ queryKey: ['assistance'] })
      void queryClient.invalidateQueries({ queryKey: ['assistance-record', id] })
      void queryClient.invalidateQueries({ queryKey: ['member-assistance'] })
      void queryClient.invalidateQueries({ queryKey: ['dashboard'] })
      navigate(form.member && linkMode === 'member' ? `/members/${form.member.id}` : '/assistance')
    },
  })

  const remove = useMutation({
    mutationFn: async () => {
      const { error } = await supabase.from('assistance_records').delete().eq('id', id!)
      if (error) throw error
    },
    onSuccess: () => {
      void queryClient.invalidateQueries({ queryKey: ['assistance'] })
      navigate('/assistance')
    },
  })

  if (!isNew && record.isLoading) return <p className="text-xs">{t('app.loading')}</p>
  if (!isNew && record.data === null) return <Alert tone="warning">{t('assistance.notFound')}</Alert>

  const set = <K extends keyof FormState>(key: K, value: FormState[K]) => setForm((f) => ({ ...f, [key]: value }))
  const selectedSensitive = tags.data?.some((tag) => tag.is_sensitive && form.tagIds.includes(tag.id))
  const valid =
    form.channels.length > 0 && form.tagIds.length > 0 && (linkMode === 'member' ? !!form.member : !!(form.person_name ?? '').trim())

  function submit(e: FormEvent) {
    e.preventDefault()
    if (valid) save.mutate()
  }

  return (
    <section className="flex flex-col gap-3">
      <PageHeader
        title={isNew ? t('assistance.new') : t('assistance.editTitle', { date: fmt.date(form.occurred_on) })}
        back={{ to: '/assistance', label: t('assistance.title') }}
      />
      {save.error && <Alert tone="error">{t('app.error', { message: save.error.message })}</Alert>}

      <form onSubmit={submit} className="grid gap-3 lg:grid-cols-3">
        <Card title={t('assistance.who')} className="lg:col-span-2">
          <div className="flex flex-col gap-2">
            <div className="flex flex-wrap gap-3 text-xs">
              <label className="inline-flex items-center gap-1.5">
                <input type="radio" className="accent-brand" checked={linkMode === 'member'} onChange={() => setLinkMode('member')} />
                {t('assistance.forMember')}
              </label>
              <label className="inline-flex items-center gap-1.5">
                <input type="radio" className="accent-brand" checked={linkMode === 'person'} onChange={() => setLinkMode('person')} />
                {t('assistance.forNonMember')}
              </label>
            </div>
            {linkMode === 'member' ? (
              <MemberPicker value={form.member} onChange={(m) => set('member', m)} />
            ) : (
              <Field label={t('assistance.personName')} hint={t('assistance.personNameHint')}>
                <Input value={form.person_name ?? ''} onChange={(e) => set('person_name', e.target.value)} />
              </Field>
            )}
            <div className="grid gap-2 sm:grid-cols-3">
              <Field label={t('assistance.date')}>
                <Input type="date" required value={form.occurred_on} onChange={(e) => set('occurred_on', e.target.value)} />
              </Field>
              <Field label={t('assistance.sex')}>
                <Select value={form.sex} onChange={(e) => set('sex', e.target.value as Sex)}>
                  {SEXES.map((s) => (
                    <option key={s} value={s}>
                      {t(`enums.sex.${s}`)}
                    </option>
                  ))}
                </Select>
              </Field>
            </div>
            <fieldset className="flex flex-wrap gap-3">
              <legend className="mb-1 text-xs font-medium text-slate-600">{t('assistance.channels')}</legend>
              {ASSISTANCE_CHANNELS.map((c) => (
                <Checkbox
                  key={c}
                  label={t(`enums.channel.${c}`)}
                  checked={form.channels.includes(c)}
                  onChange={() => set('channels', toggle<Channel>(form.channels, c))}
                />
              ))}
            </fieldset>
          </div>
        </Card>

        <Card title={t('assistance.topics')}>
          <div className="flex flex-col gap-1.5">
            <Checkbox label={t('assistance.infoMembership')} checked={form.info_membership} onChange={(e) => set('info_membership', e.target.checked)} />
            <Checkbox label={t('assistance.infoSocialAction')} checked={form.info_social_action} onChange={(e) => set('info_social_action', e.target.checked)} />
            <Checkbox label={t('assistance.infoActivities')} checked={form.info_activities} onChange={(e) => set('info_activities', e.target.checked)} />
            <Checkbox label={t('assistance.titleInformation')} checked={form.title_information} onChange={(e) => set('title_information', e.target.checked)} />
            <Checkbox label={t('assistance.titleProcessing')} checked={form.title_processing} onChange={(e) => set('title_processing', e.target.checked)} />
          </div>
        </Card>

        <Card title={t('assistance.tags')} className="lg:col-span-2">
          <div className="flex flex-wrap gap-1.5">
            {tags.data?.filter((tag) => tag.is_active || form.tagIds.includes(tag.id)).map((tag) => {
              const active = form.tagIds.includes(tag.id)
              return (
                <button
                  key={tag.id}
                  type="button"
                  aria-pressed={active}
                  onClick={() => set('tagIds', toggle(form.tagIds, tag.id))}
                  className={`rounded-full border px-2 py-0.5 text-xs ${active ? 'border-slate-700 font-semibold' : 'border-slate-300 text-slate-600'}`}
                  style={active ? { backgroundColor: tag.color ?? '#e2e8f0' } : undefined}
                >
                  {tag.code} · {fmt.localized(tag.name)}
                  {tag.is_sensitive && ' 🔒'}
                  {!tag.is_active && ` (${t('tags.inactive')})`}
                </button>
              )
            })}
          </div>
          {form.tagIds.length === 0 && <p className="mt-1 text-[11px] text-slate-500">{t('assistance.tagsRequired')}</p>}
          {selectedSensitive && !canReadPrivate && (
            <div className="mt-2">
              <Alert tone="warning">{t('assistance.sensitiveWarning')}</Alert>
            </div>
          )}
        </Card>

        <Card title={t('assistance.referrals')}>
          <div className="flex flex-col gap-1.5">
            {selectable(referrals.data, form.referralIds).map((r) => (
              <Checkbox
                key={r.id}
                label={fmt.localized(r.name)}
                checked={form.referralIds.includes(r.id)}
                onChange={() => set('referralIds', toggle(form.referralIds, r.id))}
              />
            ))}
          </div>
        </Card>

        {isNew || canReadPrivate ? (
          <Card title={t('assistance.details')} className="lg:col-span-3">
            <div className="grid gap-2 sm:grid-cols-2">
              <Field label={t('assistance.procedures')} hint={!canReadPrivate ? t('common.privateHint') : undefined}>
                <Textarea value={form.procedures} onChange={(e) => set('procedures', e.target.value)} />
              </Field>
              <Field label={t('assistance.confidentialNotes')} hint={!canReadPrivate ? t('common.privateHint') : undefined}>
                <Textarea value={form.confidential_notes} onChange={(e) => set('confidential_notes', e.target.value)} />
              </Field>
            </div>
          </Card>
        ) : (
          <div className="lg:col-span-3">
            <Alert tone="info">{t('assistance.detailsRestricted')}</Alert>
          </div>
        )}

        <div className="flex gap-1.5 lg:col-span-3">
          <Button type="submit" disabled={!valid || save.isPending}>
            {t('app.save')}
          </Button>
          <ButtonLink variant="secondary" to="/assistance">
            {t('app.cancel')}
          </ButtonLink>
          {!isNew &&
            hasRole(profile?.role, 'restricted') &&
            (confirmDelete ? (
              <span className="ml-auto flex items-center gap-1.5 text-xs">
                {t('common.confirmDelete')}
                <Button variant="danger" onClick={() => remove.mutate()} disabled={remove.isPending}>
                  {t('common.delete')}
                </Button>
                <Button variant="secondary" onClick={() => setConfirmDelete(false)}>
                  {t('app.cancel')}
                </Button>
              </span>
            ) : (
              <Button variant="danger" className="ml-auto" onClick={() => setConfirmDelete(true)}>
                {t('common.delete')}
              </Button>
            ))}
        </div>
      </form>
    </section>
  )
}
