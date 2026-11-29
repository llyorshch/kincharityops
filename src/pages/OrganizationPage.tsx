import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { useEffect, useState, type FormEvent } from 'react'
import { useTranslation } from 'react-i18next'
import { useNavigate, useParams } from 'react-router'
import { Alert, Button, ButtonLink, Card, Field, Input, PageHeader, Select, Table, Td, Textarea } from '@/components/ui'
import { selectable, useRegions } from '@/lib/catalogs'
import { useFormatters } from '@/lib/format'
import { supabase } from '@/lib/supabase'
import { ORGANIZATION_TYPES, type Organization, type OrganizationContact } from '@/lib/types'

type OrgForm = Omit<Organization, 'id' | 'phones' | 'emails'> & { phones: string; emails: string }

const EMPTY: OrgForm = {
  name: '',
  type: 'other',
  municipality: null,
  region_id: null,
  phones: '',
  emails: '',
  website: null,
  address: null,
  agreement: null,
  notes: null,
}

/** Multi-value fields are edited as comma/semicolon/newline separated text. */
const splitList = (value: string) =>
  value
    .split(/[,;\n]/)
    .map((v) => v.trim())
    .filter(Boolean)

const blankToNull = (v: string | null) => (v && v.trim() ? v.trim() : null)

export function OrganizationPage() {
  const { id } = useParams()
  const isNew = id === undefined
  const { t } = useTranslation()
  const fmt = useFormatters()
  const navigate = useNavigate()
  const queryClient = useQueryClient()
  const regions = useRegions()
  const [form, setForm] = useState<OrgForm>(EMPTY)
  const [saved, setSaved] = useState(false)
  const [confirmDelete, setConfirmDelete] = useState(false)

  const org = useQuery({
    queryKey: ['organization', id],
    enabled: !isNew,
    queryFn: async () => {
      const { data, error } = await supabase.from('organizations').select('*').eq('id', id!).single()
      if (error) throw error
      return data as Organization
    },
  })
  useEffect(() => {
    if (org.data) {
      const { id: _id, ...rest } = org.data
      setForm({ ...rest, phones: rest.phones.join(', '), emails: rest.emails.join(', ') })
    }
  }, [org.data])

  const save = useMutation({
    mutationFn: async () => {
      const payload = {
        name: form.name.trim(),
        type: form.type,
        municipality: blankToNull(form.municipality),
        region_id: form.region_id || null,
        phones: splitList(form.phones),
        emails: splitList(form.emails),
        website: blankToNull(form.website),
        address: blankToNull(form.address),
        agreement: blankToNull(form.agreement),
        notes: blankToNull(form.notes),
      }
      if (isNew) {
        const { data, error } = await supabase.from('organizations').insert(payload).select('id').single()
        if (error) throw error
        return data.id as string
      }
      const { error } = await supabase.from('organizations').update(payload).eq('id', id!)
      if (error) throw error
      return id!
    },
    onSuccess: (orgId) => {
      void queryClient.invalidateQueries({ queryKey: ['organizations'] })
      void queryClient.invalidateQueries({ queryKey: ['organization', orgId] })
      setSaved(true)
      if (isNew) navigate(`/knowledge/${orgId}`, { replace: true })
    },
  })

  const remove = useMutation({
    mutationFn: async () => {
      const { error } = await supabase.from('organizations').delete().eq('id', id!)
      if (error) throw error
    },
    onSuccess: () => {
      void queryClient.invalidateQueries({ queryKey: ['organizations'] })
      navigate('/knowledge')
    },
  })

  if (!isNew && org.isLoading) return <p className="text-xs">{t('app.loading')}</p>
  if (org.error) return <Alert tone="error">{t('app.error', { message: org.error.message })}</Alert>

  const set = <K extends keyof OrgForm>(key: K, value: OrgForm[K]) => setForm((f) => ({ ...f, [key]: value }))

  function submit(e: FormEvent) {
    e.preventDefault()
    setSaved(false)
    save.mutate()
  }

  return (
    <section className="flex flex-col gap-3">
      <PageHeader title={isNew ? t('knowledge.new') : form.name} back={{ to: '/knowledge', label: t('knowledge.title') }} />
      {saved && <Alert tone="success">{t('common.saved')}</Alert>}
      {save.error && <Alert tone="error">{t('app.error', { message: save.error.message })}</Alert>}

      <Card title={t('knowledge.organization')}>
        <form onSubmit={submit} className="grid gap-2 sm:grid-cols-4">
          <Field label={t('knowledge.name')} className="sm:col-span-2">
            <Input required value={form.name} onChange={(e) => set('name', e.target.value)} />
          </Field>
          <Field label={t('knowledge.type')}>
            <Select value={form.type} onChange={(e) => set('type', e.target.value as OrgForm['type'])}>
              {ORGANIZATION_TYPES.map((o) => (
                <option key={o} value={o}>
                  {t(`enums.organizationType.${o}`)}
                </option>
              ))}
            </Select>
          </Field>
          <Field label={t('members.region')}>
            <Select value={form.region_id ?? ''} onChange={(e) => set('region_id', e.target.value || null)}>
              <option value="">—</option>
              {selectable(regions.data, [form.region_id]).map((r) => (
                <option key={r.id} value={r.id}>
                  {fmt.localized(r.name)}
                </option>
              ))}
            </Select>
          </Field>
          <Field label={t('members.municipality')}>
            <Input value={form.municipality ?? ''} onChange={(e) => set('municipality', e.target.value)} />
          </Field>
          <Field label={t('members.address')} className="sm:col-span-3">
            <Input value={form.address ?? ''} onChange={(e) => set('address', e.target.value)} />
          </Field>
          <Field label={t('knowledge.phones')} hint={t('knowledge.listHint')}>
            <Input value={form.phones} onChange={(e) => set('phones', e.target.value)} />
          </Field>
          <Field label={t('knowledge.emails')} hint={t('knowledge.listHint')} className="sm:col-span-2">
            <Input value={form.emails} onChange={(e) => set('emails', e.target.value)} />
          </Field>
          <Field label={t('knowledge.website')}>
            <Input type="url" value={form.website ?? ''} onChange={(e) => set('website', e.target.value)} />
          </Field>
          <Field label={t('knowledge.agreement')} className="sm:col-span-4">
            <Input value={form.agreement ?? ''} onChange={(e) => set('agreement', e.target.value)} />
          </Field>
          <Field label={t('members.notes')} className="sm:col-span-4">
            <Textarea value={form.notes ?? ''} onChange={(e) => set('notes', e.target.value)} />
          </Field>
          <div className="flex gap-1.5 sm:col-span-4">
            <Button type="submit" disabled={save.isPending}>
              {t('app.save')}
            </Button>
            <ButtonLink variant="secondary" to="/knowledge">
              {t('app.cancel')}
            </ButtonLink>
            {!isNew &&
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
          {remove.error && (
            <div className="sm:col-span-4">
              <Alert tone="error">{t('app.error', { message: remove.error.message })}</Alert>
            </div>
          )}
        </form>
      </Card>

      {!isNew && id && <PeopleCard organizationId={id} />}
    </section>
  )
}

type PersonForm = { full_name: string; position: string; phones: string; emails: string; liaison: string; notes: string }
const EMPTY_PERSON: PersonForm = { full_name: '', position: '', phones: '', emails: '', liaison: '', notes: '' }

function PeopleCard({ organizationId }: { organizationId: string }) {
  const { t } = useTranslation()
  const fmt = useFormatters()
  const queryClient = useQueryClient()
  const [editing, setEditing] = useState<string | 'new' | null>(null)
  const [form, setForm] = useState<PersonForm>(EMPTY_PERSON)

  const people = useQuery({
    queryKey: ['organization-contacts', organizationId],
    queryFn: async () => {
      const { data, error } = await supabase
        .from('organization_contacts')
        .select('*')
        .eq('organization_id', organizationId)
        .order('full_name')
      if (error) throw error
      return data as OrganizationContact[]
    },
  })
  const refresh = () => void queryClient.invalidateQueries({ queryKey: ['organization-contacts', organizationId] })

  const save = useMutation({
    mutationFn: async () => {
      const payload = {
        organization_id: organizationId,
        full_name: form.full_name.trim(),
        position: blankToNull(form.position),
        phones: splitList(form.phones),
        emails: splitList(form.emails),
        liaison: blankToNull(form.liaison),
        notes: blankToNull(form.notes),
        verified_on: new Date().toISOString().slice(0, 10),
      }
      const { error } =
        editing === 'new'
          ? await supabase.from('organization_contacts').insert(payload)
          : await supabase.from('organization_contacts').update(payload).eq('id', editing!)
      if (error) throw error
    },
    onSuccess: () => {
      setEditing(null)
      refresh()
    },
  })
  const remove = useMutation({
    mutationFn: async (personId: string) => {
      const { error } = await supabase.from('organization_contacts').delete().eq('id', personId)
      if (error) throw error
    },
    onSuccess: refresh,
  })

  function startEdit(p: OrganizationContact | null) {
    setEditing(p ? p.id : 'new')
    setForm(
      p
        ? {
            full_name: p.full_name,
            position: p.position ?? '',
            phones: p.phones.join(', '),
            emails: p.emails.join(', '),
            liaison: p.liaison ?? '',
            notes: p.notes ?? '',
          }
        : EMPTY_PERSON,
    )
  }

  return (
    <Card
      title={t('knowledge.people')}
      actions={
        editing === null && (
          <Button variant="secondary" onClick={() => startEdit(null)}>
            + {t('knowledge.addPerson')}
          </Button>
        )
      }
    >
      <div className="flex flex-col gap-2">
        {editing !== null && (
          <form
            className="grid gap-2 rounded-md bg-slate-50 p-2 sm:grid-cols-4"
            onSubmit={(e) => {
              e.preventDefault()
              save.mutate()
            }}
          >
            <Field label={t('knowledge.personName')}>
              <Input required value={form.full_name} onChange={(e) => setForm({ ...form, full_name: e.target.value })} />
            </Field>
            <Field label={t('knowledge.position')}>
              <Input value={form.position} onChange={(e) => setForm({ ...form, position: e.target.value })} />
            </Field>
            <Field label={t('knowledge.phones')} hint={t('knowledge.listHint')}>
              <Input value={form.phones} onChange={(e) => setForm({ ...form, phones: e.target.value })} />
            </Field>
            <Field label={t('knowledge.emails')} hint={t('knowledge.listHint')}>
              <Input value={form.emails} onChange={(e) => setForm({ ...form, emails: e.target.value })} />
            </Field>
            <Field label={t('knowledge.liaison')}>
              <Input value={form.liaison} onChange={(e) => setForm({ ...form, liaison: e.target.value })} />
            </Field>
            <Field label={t('members.notes')} className="sm:col-span-3">
              <Input value={form.notes} onChange={(e) => setForm({ ...form, notes: e.target.value })} />
            </Field>
            <div className="flex gap-1.5 sm:col-span-4">
              <Button type="submit" disabled={save.isPending}>
                {t('app.save')}
              </Button>
              <Button variant="secondary" onClick={() => setEditing(null)}>
                {t('app.cancel')}
              </Button>
            </div>
            {save.error && (
              <div className="sm:col-span-4">
                <Alert tone="error">{t('app.error', { message: save.error.message })}</Alert>
              </div>
            )}
          </form>
        )}
        {people.data && people.data.length === 0 && <p className="text-xs text-slate-500">{t('knowledge.noPeople')}</p>}
        {people.data && people.data.length > 0 && (
          <Table
            columns={[
              t('knowledge.personName'),
              t('knowledge.position'),
              t('knowledge.phones'),
              t('knowledge.emails'),
              t('knowledge.verifiedOn'),
              '',
            ]}
          >
            {people.data.map((p) => (
              <tr key={p.id}>
                <Td className="font-medium">{p.full_name}</Td>
                <Td>{p.position ?? '—'}</Td>
                <Td className="whitespace-nowrap">{p.phones.join(', ') || '—'}</Td>
                <Td>
                  {p.emails.map((e) => (
                    <a key={e} href={`mailto:${e}`} className="mr-1 text-brand hover:underline">
                      {e}
                    </a>
                  ))}
                </Td>
                <Td>{fmt.date(p.verified_on)}</Td>
                <Td className="text-right whitespace-nowrap">
                  <Button variant="ghost" onClick={() => startEdit(p)}>
                    {t('common.edit')}
                  </Button>
                  <Button variant="ghost" onClick={() => remove.mutate(p.id)} aria-label={t('common.delete')}>
                    ✕
                  </Button>
                </Td>
              </tr>
            ))}
          </Table>
        )}
      </div>
    </Card>
  )
}
