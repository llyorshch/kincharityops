import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { useEffect, useState, type FormEvent } from 'react'
import { useTranslation } from 'react-i18next'
import { Link, useLocation, useNavigate, useParams } from 'react-router'
import {
  Alert,
  Badge,
  Button,
  ButtonLink,
  Card,
  Checkbox,
  Field,
  Input,
  PageHeader,
  Select,
  Table,
  Td,
  Textarea,
} from '@/components/ui'
import { useAuth } from '@/lib/auth'
import { selectable, useRegions, useSpecialZones } from '@/lib/catalogs'
import { sendWelcomeEmail, trySendWelcomeEmail, type WelcomeOutcome } from '@/lib/email'
import { today, useFormatters } from '@/lib/format'
import { LOCALES } from '@/lib/i18n'
import { supabase } from '@/lib/supabase'
import {
  DOCUMENT_TYPES,
  FAMILY_RELATIONSHIPS,
  hasRole,
  MEMBER_ORIGINS,
  MEMBER_STATUSES,
  MEMBER_STATUS_STYLES,
  TITLE_CATEGORIES,
  type FamilyMember,
  type FamilyRelationship,
  type Member,
  type MemberPrivate,
} from '@/lib/types'

type MemberForm = Omit<Member, 'id' | 'member_number' | 'left_on' | 'leave_reason'>
type PrivateForm = Omit<MemberPrivate, 'member_id'>

const EMPTY_MEMBER: MemberForm = {
  joined_on: today(),
  first_name: '',
  last_name: '',
  email: null,
  phone: null,
  postal_code: null,
  municipality: null,
  region_id: null,
  origin: null,
  status: 'pending_payment',
  issue_reason: null,
  welcome_email_sent_on: null,
  in_broadcast_groups: false,
  gdpr_consent_at: null,
  communications_consent: false,
}

const EMPTY_PRIVATE: PrivateForm = {
  document_type: null,
  document_number: null,
  address: null,
  fee_exempt: false,
  fee_exemption_reason: null,
  single_parent_title_number: null,
  single_parent_title_category: null,
  family_has_care_needs: false,
  notes: null,
}

/** Empty strings from inputs are stored as NULL. */
const nullify = <T extends object>(obj: T): T =>
  Object.fromEntries(Object.entries(obj).map(([k, v]) => [k, v === '' ? null : v])) as T

export function MemberPage() {
  const { id } = useParams()
  const isNew = id === undefined
  const { t } = useTranslation()
  const navigate = useNavigate()
  const queryClient = useQueryClient()
  const { profile } = useAuth()
  const canReadPrivate = hasRole(profile?.role, 'restricted')
  const fmt = useFormatters()

  const member = useQuery({
    queryKey: ['member', id],
    enabled: !isNew,
    queryFn: async () => {
      const { data, error } = await supabase.from('members').select('*').eq('id', id!).single()
      if (error) throw error
      return data as Member
    },
  })
  const memberPrivate = useQuery({
    queryKey: ['member_private', id],
    enabled: !isNew && canReadPrivate,
    queryFn: async () => {
      const { data, error } = await supabase.from('member_private').select('*').eq('member_id', id!).maybeSingle()
      if (error) throw error
      return data as MemberPrivate | null
    },
  })

  const [form, setForm] = useState<MemberForm>(EMPTY_MEMBER)
  const [privateForm, setPrivateForm] = useState<PrivateForm>(EMPTY_PRIVATE)
  const [saved, setSaved] = useState(false)
  const [sendWelcome, setSendWelcome] = useState(true)
  const { i18n } = useTranslation()
  const location = useLocation()
  const welcomeResult = (location.state as { welcome?: WelcomeOutcome } | null)?.welcome
  const specialZones = useSpecialZones()
  const memberZones = useQuery({
    queryKey: ['member-zones', id],
    enabled: !isNew,
    queryFn: async () => {
      const { data, error } = await supabase.from('member_special_zones').select('special_zone_id').eq('member_id', id!)
      if (error) throw error
      return data.map((z) => z.special_zone_id as string)
    },
  })
  const [zoneIds, setZoneIds] = useState<string[] | null>(null)
  const currentZoneIds = zoneIds ?? memberZones.data ?? []

  async function saveZones(memberId: string) {
    if (zoneIds === null) return
    const { error } = await supabase.from('member_special_zones').delete().eq('member_id', memberId)
    if (error) throw error
    if (zoneIds.length) {
      const { error: e2 } = await supabase
        .from('member_special_zones')
        .insert(zoneIds.map((special_zone_id) => ({ member_id: memberId, special_zone_id })))
      if (e2) throw e2
    }
  }

  useEffect(() => {
    if (member.data) {
      const { id: _id, member_number: _n, left_on: _l, leave_reason: _r, ...rest } = member.data as Member & Record<string, unknown>
      setForm(rest as MemberForm)
    }
  }, [member.data])
  useEffect(() => {
    if (memberPrivate.data) {
      const { member_id: _m, ...rest } = memberPrivate.data
      setPrivateForm(rest)
    }
  }, [memberPrivate.data])

  const save = useMutation({
    mutationFn: async () => {
      const payload = nullify({
        joined_on: form.joined_on,
        first_name: form.first_name,
        last_name: form.last_name,
        email: form.email,
        phone: form.phone,
        postal_code: form.postal_code,
        municipality: form.municipality,
        region_id: form.region_id,
        origin: form.origin,
        status: form.status,
        issue_reason: form.issue_reason,
        welcome_email_sent_on: form.welcome_email_sent_on,
        in_broadcast_groups: form.in_broadcast_groups,
        gdpr_consent_at: form.gdpr_consent_at,
        communications_consent: form.communications_consent,
      })
      const privatePayload = nullify(privateForm)
      const hasPrivateData = Object.values(privatePayload).some((v) => v !== null && v !== false)

      if (isNew) {
        const { data, error } = await supabase.from('members').insert(payload).select('id').single()
        if (error) throw error
        if (hasPrivateData) {
          const { error: e2 } = await supabase.from('member_private').insert({ member_id: data.id, ...privatePayload })
          if (e2) throw e2
        }
        await saveZones(data.id as string)
        const welcome =
          sendWelcome && payload.email
            ? await trySendWelcomeEmail(data.id as string, i18n.resolvedLanguage ?? 'en')
            : undefined
        return { id: data.id as string, welcome }
      }
      const { error } = await supabase.from('members').update(payload).eq('id', id!)
      if (error) throw error
      if (canReadPrivate && (hasPrivateData || memberPrivate.data)) {
        const { error: e2 } = await supabase.from('member_private').upsert({ member_id: id!, ...privatePayload })
        if (e2) throw e2
      }
      await saveZones(id!)
      return { id: id!, welcome: undefined }
    },
    onSuccess: ({ id: memberId, welcome }) => {
      void queryClient.invalidateQueries({ queryKey: ['members'] })
      void queryClient.invalidateQueries({ queryKey: ['member', memberId] })
      void queryClient.invalidateQueries({ queryKey: ['member_private', memberId] })
      void queryClient.invalidateQueries({ queryKey: ['member-zones', memberId] })
      setZoneIds(null)
      setSaved(true)
      if (isNew) navigate(`/members/${memberId}`, { replace: true, state: { welcome } })
    },
  })

  if (!isNew && member.isLoading) return <p className="text-xs">{t('app.loading')}</p>
  if (member.error) return <Alert tone="error">{t('app.error', { message: member.error.message })}</Alert>

  const set = <K extends keyof MemberForm>(key: K, value: MemberForm[K]) => setForm((f) => ({ ...f, [key]: value }))
  const setP = <K extends keyof PrivateForm>(key: K, value: PrivateForm[K]) =>
    setPrivateForm((f) => ({ ...f, [key]: value }))
  const showPrivateEditor = isNew || canReadPrivate

  function submit(e: FormEvent) {
    e.preventDefault()
    setSaved(false)
    save.mutate()
  }

  const title = isNew
    ? t('members.new')
    : `#${member.data?.member_number} · ${member.data?.first_name} ${member.data?.last_name}`

  return (
    <section className="flex flex-col gap-3">
      <PageHeader
        title={title}
        back={{ to: '/members', label: t('members.title') }}
        actions={
          !isNew &&
          member.data && (
            <>
              <Badge className={MEMBER_STATUS_STYLES[member.data.status]}>
                {t(`enums.memberStatus.${member.data.status}`)}
              </Badge>
              <ButtonLink variant="secondary" to={`/assistance/new?member=${id}`}>
                + {t('assistance.new')}
              </ButtonLink>
            </>
          )
        }
      />

      {saved && <Alert tone="success">{t('common.saved')}</Alert>}
      {welcomeResult?.status === 'sent' && <Alert tone="success">{t('welcome.sentAfterCreate')}</Alert>}
      {welcomeResult?.status === 'captured' && <Alert tone="info">{t('welcome.capturedAfterCreate')}</Alert>}
      {welcomeResult?.status === 'failed' && (
        <Alert tone="warning">{t('welcome.failedAfterCreate', { message: welcomeResult.message })}</Alert>
      )}
      {save.error && <Alert tone="error">{t('app.error', { message: save.error.message })}</Alert>}

      <form onSubmit={submit} className="grid gap-3 lg:grid-cols-3">
        <Card title={t('members.mainData')} className="lg:col-span-2">
          <div className="grid gap-2 sm:grid-cols-4">
            <Field label={t('members.firstName')}>
              <Input required value={form.first_name} onChange={(e) => set('first_name', e.target.value)} />
            </Field>
            <Field label={t('members.lastName')} className="sm:col-span-2">
              <Input required value={form.last_name} onChange={(e) => set('last_name', e.target.value)} />
            </Field>
            <Field label={t('members.joinedOn')}>
              <Input type="date" required value={form.joined_on} onChange={(e) => set('joined_on', e.target.value)} />
            </Field>
            <Field label={t('members.email')} className="sm:col-span-2">
              <Input type="email" value={form.email ?? ''} onChange={(e) => set('email', e.target.value)} />
            </Field>
            <Field label={t('members.phone')}>
              <Input type="tel" value={form.phone ?? ''} onChange={(e) => set('phone', e.target.value)} />
            </Field>
            <Field label={t('members.origin')}>
              <Select value={form.origin ?? ''} onChange={(e) => set('origin', (e.target.value || null) as MemberForm['origin'])}>
                <option value="">—</option>
                {MEMBER_ORIGINS.map((o) => (
                  <option key={o} value={o}>
                    {t(`enums.memberOrigin.${o}`)}
                  </option>
                ))}
              </Select>
            </Field>
            <Field label={t('members.postalCode')}>
              <Input
                inputMode="numeric"
                pattern="[0-9]{5}"
                value={form.postal_code ?? ''}
                onChange={(e) => set('postal_code', e.target.value)}
              />
            </Field>
            <Field label={t('members.municipality')} className="sm:col-span-2">
              <Input value={form.municipality ?? ''} onChange={(e) => set('municipality', e.target.value)} />
            </Field>
            <RegionSelect value={form.region_id} onChange={(v) => set('region_id', v)} />
            {selectable(specialZones.data, currentZoneIds).length > 0 && (
              <fieldset className="flex flex-wrap items-center gap-3 sm:col-span-4">
                <legend className="mb-1 text-xs font-medium text-slate-600">{t('members.specialZones')}</legend>
                {selectable(specialZones.data, currentZoneIds).map((z) => (
                  <Checkbox
                    key={z.id}
                    label={fmt.localized(z.name)}
                    title={fmt.localized(z.description)}
                    checked={currentZoneIds.includes(z.id)}
                    onChange={() =>
                      setZoneIds(
                        currentZoneIds.includes(z.id) ? currentZoneIds.filter((v) => v !== z.id) : [...currentZoneIds, z.id],
                      )
                    }
                  />
                ))}
              </fieldset>
            )}
          </div>
        </Card>

        <Card title={t('members.statusAndConsent')}>
          <div className="grid gap-2">
            <Field label={t('members.status')}>
              <Select
                value={form.status}
                onChange={(e) => set('status', e.target.value as MemberForm['status'])}
                disabled={member.data?.status === 'left'}
              >
                {MEMBER_STATUSES.filter((s) => s !== 'left' || member.data?.status === 'left').map((s) => (
                  <option key={s} value={s}>
                    {t(`enums.memberStatus.${s}`)}
                  </option>
                ))}
              </Select>
            </Field>
            {form.status === 'issue' && (
              <Field label={t('members.issueReason')}>
                <Input value={form.issue_reason ?? ''} onChange={(e) => set('issue_reason', e.target.value)} />
              </Field>
            )}
            <Field label={t('members.welcomeEmailSentOn')}>
              <Input
                type="date"
                value={form.welcome_email_sent_on ?? ''}
                onChange={(e) => set('welcome_email_sent_on', e.target.value)}
              />
            </Field>
            <Checkbox
              label={t('members.inBroadcastGroups')}
              checked={form.in_broadcast_groups}
              onChange={(e) => set('in_broadcast_groups', e.target.checked)}
            />
            <Checkbox
              label={t('common.gdprConsent')}
              checked={form.gdpr_consent_at !== null}
              onChange={(e) => set('gdpr_consent_at', e.target.checked ? new Date().toISOString() : null)}
            />
            <Checkbox
              label={t('members.communicationsConsent')}
              checked={form.communications_consent}
              onChange={(e) => set('communications_consent', e.target.checked)}
            />
          </div>
        </Card>

        {showPrivateEditor ? (
          <Card title={t('members.privateData')} className="lg:col-span-3">
            <p className="mb-2 text-[11px] text-slate-500">{isNew && !canReadPrivate ? t('common.privateHint') : t('members.privateDataHint')}</p>
            <div className="grid gap-2 sm:grid-cols-4">
              <Field label={t('members.documentType')}>
                <Select
                  value={privateForm.document_type ?? ''}
                  onChange={(e) => setP('document_type', (e.target.value || null) as PrivateForm['document_type'])}
                >
                  <option value="">—</option>
                  {DOCUMENT_TYPES.map((d) => (
                    <option key={d} value={d}>
                      {t(`enums.documentType.${d}`)}
                    </option>
                  ))}
                </Select>
              </Field>
              <Field label={t('members.documentNumber')}>
                <Input
                  value={privateForm.document_number ?? ''}
                  onChange={(e) => setP('document_number', e.target.value.toUpperCase())}
                />
              </Field>
              <Field label={t('members.address')} className="sm:col-span-2">
                <Input value={privateForm.address ?? ''} onChange={(e) => setP('address', e.target.value)} />
              </Field>
              <Field label={t('members.titleCategory')}>
                <Select
                  value={privateForm.single_parent_title_category ?? ''}
                  onChange={(e) =>
                    setP('single_parent_title_category', (e.target.value || null) as PrivateForm['single_parent_title_category'])
                  }
                >
                  <option value="">—</option>
                  {TITLE_CATEGORIES.map((c) => (
                    <option key={c} value={c}>
                      {t(`enums.titleCategory.${c}`)}
                    </option>
                  ))}
                </Select>
              </Field>
              <Field label={t('members.titleNumber')}>
                <Input
                  value={privateForm.single_parent_title_number ?? ''}
                  onChange={(e) => setP('single_parent_title_number', e.target.value)}
                />
              </Field>
              <div className="flex flex-col justify-end gap-1 sm:col-span-2">
                <Checkbox
                  label={t('members.feeExempt')}
                  checked={privateForm.fee_exempt}
                  onChange={(e) => setP('fee_exempt', e.target.checked)}
                />
                <Checkbox
                  label={t('members.familyHasCareNeeds')}
                  checked={privateForm.family_has_care_needs}
                  onChange={(e) => setP('family_has_care_needs', e.target.checked)}
                />
              </div>
              {privateForm.fee_exempt && (
                <Field label={t('members.feeExemptionReason')} className="sm:col-span-4">
                  <Input
                    value={privateForm.fee_exemption_reason ?? ''}
                    onChange={(e) => setP('fee_exemption_reason', e.target.value)}
                  />
                </Field>
              )}
              <Field label={t('members.notes')} className="sm:col-span-4">
                <Textarea value={privateForm.notes ?? ''} onChange={(e) => setP('notes', e.target.value)} />
              </Field>
            </div>
          </Card>
        ) : (
          <div className="lg:col-span-3">
            <Alert tone="info">{t('members.privateDataRestricted')}</Alert>
          </div>
        )}

        <div className="flex flex-wrap items-center gap-3 lg:col-span-3">
          {isNew && (
            <Checkbox
              label={t('welcome.sendOnCreate')}
              checked={sendWelcome && !!form.email}
              disabled={!form.email}
              onChange={(e) => setSendWelcome(e.target.checked)}
            />
          )}
        </div>
        <div className="flex gap-1.5 lg:col-span-3">
          <Button type="submit" disabled={save.isPending}>
            {isNew ? t('members.create') : t('app.save')}
          </Button>
          <ButtonLink variant="secondary" to="/members">
            {t('app.cancel')}
          </ButtonLink>
        </div>
      </form>

      {!isNew && member.data && (
        <div className="grid gap-3 md:grid-cols-2 xl:grid-cols-4">
          <FamilyCard memberId={member.data.id} />
          <MemberAssistanceCard memberId={member.data.id} />
          <WelcomeEmailCard member={member.data} />
          <LeaveCard member={member.data} />
        </div>
      )}
    </section>
  )
}

function RegionSelect({ value, onChange }: { value: string | null; onChange: (v: string | null) => void }) {
  const { t } = useTranslation()
  const fmt = useFormatters()
  const regions = useRegions()
  return (
    <Field label={t('members.region')}>
      <Select value={value ?? ''} onChange={(e) => onChange(e.target.value || null)}>
        <option value="">—</option>
        {selectable(regions.data, [value]).map((r) => (
          <option key={r.id} value={r.id}>
            {fmt.localized(r.name)}
          </option>
        ))}
      </Select>
    </Field>
  )
}

function FamilyCard({ memberId }: { memberId: string }) {
  const { t } = useTranslation()
  const queryClient = useQueryClient()
  const [relationship, setRelationship] = useState<FamilyRelationship>('child')
  const [birthYear, setBirthYear] = useState('')
  const currentYear = new Date().getFullYear()

  const family = useQuery({
    queryKey: ['family', memberId],
    queryFn: async () => {
      const { data, error } = await supabase
        .from('family_members')
        .select('id, member_id, relationship, birth_year')
        .eq('member_id', memberId)
        .order('birth_year')
      if (error) throw error
      return data as FamilyMember[]
    },
  })
  const refresh = () => void queryClient.invalidateQueries({ queryKey: ['family', memberId] })

  const add = useMutation({
    mutationFn: async () => {
      const { error } = await supabase
        .from('family_members')
        .insert({ member_id: memberId, relationship, birth_year: Number(birthYear) })
      if (error) throw error
    },
    onSuccess: () => {
      setBirthYear('')
      refresh()
    },
  })
  const remove = useMutation({
    mutationFn: async (familyMemberId: string) => {
      const { error } = await supabase.from('family_members').delete().eq('id', familyMemberId)
      if (error) throw error
    },
    onSuccess: refresh,
  })

  const size = 1 + (family.data?.length ?? 0)

  return (
    <Card title={`${t('family.title')} · ${t('family.size', { count: size })}`}>
      <div className="flex flex-col gap-2">
        {family.data && family.data.length > 0 ? (
          <Table columns={[t('family.relationship'), t('family.birthYear'), t('family.age'), '']}>
            {family.data.map((f) => (
              <tr key={f.id}>
                <Td>{t(`enums.relationship.${f.relationship}`)}</Td>
                <Td className="tabular-nums">{f.birth_year}</Td>
                <Td className="tabular-nums">{currentYear - f.birth_year}</Td>
                <Td className="text-right">
                  <Button variant="ghost" onClick={() => remove.mutate(f.id)} aria-label={t('family.remove')}>
                    ✕
                  </Button>
                </Td>
              </tr>
            ))}
          </Table>
        ) : (
          <p className="text-xs text-slate-500">{t('family.empty')}</p>
        )}
        <form
          className="flex flex-wrap items-end gap-1.5"
          onSubmit={(e) => {
            e.preventDefault()
            add.mutate()
          }}
        >
          <Field label={t('family.relationship')}>
            <Select value={relationship} onChange={(e) => setRelationship(e.target.value as FamilyRelationship)}>
              {FAMILY_RELATIONSHIPS.map((r) => (
                <option key={r} value={r}>
                  {t(`enums.relationship.${r}`)}
                </option>
              ))}
            </Select>
          </Field>
          <Field label={t('family.birthYear')}>
            <Input
              type="number"
              required
              min={1900}
              max={currentYear}
              className="w-20"
              value={birthYear}
              onChange={(e) => setBirthYear(e.target.value)}
            />
          </Field>
          <Button type="submit" disabled={add.isPending}>
            + {t('family.add')}
          </Button>
        </form>
        {(add.error || remove.error) && (
          <Alert tone="error">{t('app.error', { message: (add.error ?? remove.error)!.message })}</Alert>
        )}
      </div>
    </Card>
  )
}

function MemberAssistanceCard({ memberId }: { memberId: string }) {
  const { t } = useTranslation()
  const fmt = useFormatters()
  const records = useQuery({
    queryKey: ['member-assistance', memberId],
    queryFn: async () => {
      const { data, error, count } = await supabase
        .from('assistance_records')
        .select('id, occurred_on, channels', { count: 'exact' })
        .eq('member_id', memberId)
        .order('occurred_on', { ascending: false })
        .limit(5)
      if (error) throw error
      return { rows: data as { id: string; occurred_on: string; channels: string[] }[], total: count ?? 0 }
    },
  })
  return (
    <Card
      title={`${t('nav.assistance')} (${records.data?.total ?? 0})`}
      actions={
        <Link to={`/assistance?member=${memberId}`} className="text-xs text-brand hover:underline">
          {t('common.viewAll')}
        </Link>
      }
    >
      {records.data && records.data.rows.length === 0 && <p className="text-xs text-slate-500">{t('assistance.empty')}</p>}
      <ul className="flex flex-col divide-y divide-slate-100 text-xs">
        {records.data?.rows.map((r) => (
          <li key={r.id}>
            <Link to={`/assistance/${r.id}`} className="flex justify-between py-1 hover:underline">
              <span>{fmt.date(r.occurred_on)}</span>
              <span className="text-slate-500">{r.channels.map((c) => t(`enums.channel.${c}`)).join(', ')}</span>
            </Link>
          </li>
        ))}
      </ul>
    </Card>
  )
}

function LeaveCard({ member }: { member: Member }) {
  const { t } = useTranslation()
  const fmt = useFormatters()
  const queryClient = useQueryClient()
  const [reason, setReason] = useState('')
  const [confirming, setConfirming] = useState(false)

  const update = useMutation({
    mutationFn: async (leave: boolean) => {
      const { error } = await supabase
        .from('members')
        .update(leave ? { status: 'left', leave_reason: reason || null } : { status: 'pending_payment' })
        .eq('id', member.id)
      if (error) throw error
    },
    onSuccess: () => {
      setConfirming(false)
      void queryClient.invalidateQueries({ queryKey: ['member', member.id] })
      void queryClient.invalidateQueries({ queryKey: ['members'] })
    },
  })

  if (member.status === 'left') {
    return (
      <Card title={t('leave.title')}>
        <div className="flex flex-col gap-2 text-xs">
          <p>{t('leave.leftOn', { date: fmt.date(member.left_on) })}</p>
          {member.leave_reason && <p className="text-slate-600">{member.leave_reason}</p>}
          <div>
            <Button variant="secondary" onClick={() => update.mutate(false)} disabled={update.isPending}>
              {t('leave.readmit')}
            </Button>
          </div>
        </div>
      </Card>
    )
  }

  return (
    <Card title={t('leave.title')}>
      <div className="flex flex-col gap-2">
        <p className="text-xs text-slate-600">{t('leave.description')}</p>
        {!confirming ? (
          <div>
            <Button variant="danger" onClick={() => setConfirming(true)}>
              {t('leave.action')}
            </Button>
          </div>
        ) : (
          <>
            <Field label={t('leave.reason')}>
              <Input value={reason} onChange={(e) => setReason(e.target.value)} />
            </Field>
            <div className="flex gap-1.5">
              <Button variant="danger" onClick={() => update.mutate(true)} disabled={update.isPending}>
                {t('leave.confirm')}
              </Button>
              <Button variant="secondary" onClick={() => setConfirming(false)}>
                {t('app.cancel')}
              </Button>
            </div>
          </>
        )}
        {update.error && <Alert tone="error">{t('app.error', { message: update.error.message })}</Alert>}
      </div>
    </Card>
  )
}

interface EmailLogEntry {
  id: number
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

function WelcomeEmailCard({ member }: { member: Member }) {
  const { t, i18n } = useTranslation()
  const fmt = useFormatters()
  const queryClient = useQueryClient()
  const [locale, setLocale] = useState(i18n.resolvedLanguage ?? 'en')
  const [previewId, setPreviewId] = useState<number | null>(null)
  const history = useQuery({
    queryKey: ['email-log', member.id],
    queryFn: async () => {
      const { data, error } = await supabase
        .from('email_log')
        .select('id, status, recipient, locale, subject, error, sent_at')
        .eq('member_id', member.id)
        .order('sent_at', { ascending: false })
        .limit(5)
      if (error) throw error
      return data as EmailLogEntry[]
    },
  })
  const send = useMutation({
    mutationFn: () => sendWelcomeEmail(member.id, locale),
    onSuccess: (result) => {
      void queryClient.invalidateQueries({ queryKey: ['member', member.id] })
      void queryClient.invalidateQueries({ queryKey: ['email-log', member.id] })
      if (result.captured && result.log_id) setPreviewId(result.log_id)
    },
    onError: () => void queryClient.invalidateQueries({ queryKey: ['email-log', member.id] }),
  })
  const dateTime = new Intl.DateTimeFormat(i18n.resolvedLanguage === 'ca-valencia' ? 'ca' : i18n.resolvedLanguage, {
    dateStyle: 'short',
    timeStyle: 'short',
  })

  return (
    <Card title={t('welcome.title')}>
      <div className="flex flex-col gap-2 text-xs">
        <p className="text-slate-600">
          {member.welcome_email_sent_on
            ? t('welcome.lastSent', { date: fmt.date(member.welcome_email_sent_on) })
            : t('welcome.neverSent')}
        </p>
        {!member.email ? (
          <Alert tone="warning">{t('welcome.noEmail')}</Alert>
        ) : (
          <div className="flex flex-wrap items-end gap-1.5">
            <Field label={t('welcome.language')}>
              <Select value={locale} onChange={(e) => setLocale(e.target.value)}>
                {LOCALES.map((l) => (
                  <option key={l.code} value={l.code}>
                    {l.label}
                  </option>
                ))}
              </Select>
            </Field>
            <Button variant="secondary" onClick={() => send.mutate()} disabled={send.isPending || member.status === 'left'}>
              {send.isPending ? t('app.loading') : member.welcome_email_sent_on ? t('welcome.resend') : t('welcome.send')}
            </Button>
          </div>
        )}
        {send.isSuccess &&
          (send.data.captured ? (
            <Alert tone="info">{t('welcome.captured', { email: send.data.recipient })}</Alert>
          ) : (
            <Alert tone="success">{t('welcome.sent', { email: send.data.recipient })}</Alert>
          ))}
        {send.error && <Alert tone="error">{t('app.error', { message: send.error.message })}</Alert>}

        {history.data && history.data.length > 0 && (
          <div className="flex flex-col gap-1 border-t border-slate-100 pt-2">
            <h3 className="text-[11px] font-medium text-slate-500">{t('welcome.history')}</h3>
            <ul className="flex flex-col gap-1">
              {history.data.map((entry) => (
                <li key={entry.id} className="flex flex-wrap items-center gap-1.5" title={entry.error ?? undefined}>
                  <Badge className={EMAIL_STATUS_STYLES[entry.status]}>{t(`welcome.status.${entry.status}`)}</Badge>
                  <span className="tabular-nums text-slate-600">{dateTime.format(new Date(entry.sent_at))}</span>
                  <span className="text-slate-500">{entry.locale}</span>
                  {entry.status === 'captured' && (
                    <Button variant="ghost" className="ml-auto" onClick={() => setPreviewId(entry.id)}>
                      {t('welcome.preview')}
                    </Button>
                  )}
                </li>
              ))}
            </ul>
          </div>
        )}
      </div>
      {previewId !== null && <EmailPreviewDialog logId={previewId} onClose={() => setPreviewId(null)} />}
    </Card>
  )
}

/** Shows a captured (not sent) e-mail exactly as the recipient would see it. */
function EmailPreviewDialog({ logId, onClose }: { logId: number; onClose: () => void }) {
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
              {entry.data?.subject ?? t('welcome.title')}
            </h2>
            {entry.data && <span className="text-slate-500">{t('welcome.previewTo', { email: entry.data.recipient })}</span>}
          </div>
          <Button variant="ghost" onClick={onClose} aria-label={t('app.close')}>
            ✕
          </Button>
        </header>
        <Alert tone="info">{t('welcome.captureNotice')}</Alert>
        {entry.isLoading && <p className="text-xs">{t('app.loading')}</p>}
        {entry.error && <Alert tone="error">{t('app.error', { message: entry.error.message })}</Alert>}
        {entry.data &&
          (entry.data.body_html ? (
            // Empty sandbox: no scripts, no same-origin access, no navigation.
            <iframe
              title={entry.data.subject ?? t('welcome.title')}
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
