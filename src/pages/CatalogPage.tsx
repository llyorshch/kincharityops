import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { useState, type FormEvent } from 'react'
import { useTranslation } from 'react-i18next'
import { Alert, Badge, Button, Card, Checkbox, Field, Input, PageHeader, Select, Table, Td, Textarea } from '@/components/ui'
import { useFormatters } from '@/lib/format'
import { LOCALES } from '@/lib/i18n'
import { supabase } from '@/lib/supabase'
import type { Localized } from '@/lib/types'
import { SettingsNav } from './SettingsNav'

/** Describes a simple translatable catalog table managed by administrators. */
export interface CatalogConfig {
  table: 'regions' | 'special_zones' | 'referral_bodies'
  /** i18n key prefix, e.g. "catalogs.regions" → .title, .description, .new */
  i18nPrefix: string
  hasCode: boolean
  hasDescription: boolean
  hasOrganization: boolean
  /** Relations counted to show usage and block deletion. Keys are PostgREST embedded relation names. */
  usage: { relation: string; labelKey: string }[]
}

export const REGIONS_CATALOG: CatalogConfig = {
  table: 'regions',
  i18nPrefix: 'catalogs.regions',
  hasCode: true,
  hasDescription: false,
  hasOrganization: false,
  usage: [
    { relation: 'members', labelKey: 'nav.members' },
    { relation: 'organizations', labelKey: 'dashboard.organizations' },
  ],
}

export const SPECIAL_ZONES_CATALOG: CatalogConfig = {
  table: 'special_zones',
  i18nPrefix: 'catalogs.specialZones',
  hasCode: true,
  hasDescription: true,
  hasOrganization: false,
  usage: [{ relation: 'member_special_zones', labelKey: 'nav.members' }],
}

export const REFERRAL_BODIES_CATALOG: CatalogConfig = {
  table: 'referral_bodies',
  i18nPrefix: 'catalogs.referralBodies',
  hasCode: false,
  hasDescription: false,
  hasOrganization: true,
  usage: [{ relation: 'assistance_record_referrals', labelKey: 'nav.assistance' }],
}

interface Entry {
  id: string
  code?: string
  name: Localized
  description?: Localized | null
  organization_id?: string | null
  is_active: boolean
  [relation: string]: unknown
}

interface EntryForm {
  code: string
  name: Localized
  description: Localized
  organization_id: string
  is_active: boolean
}

const emptyLocalized = (): Localized => Object.fromEntries(LOCALES.map((l) => [l.code, '']))

const cleanLocalized = (value: Localized) => {
  const entries = Object.entries(value).filter(([, v]) => v.trim())
  return entries.length ? Object.fromEntries(entries.map(([k, v]) => [k, v.trim()])) : null
}

export function CatalogPage({ config }: { config: CatalogConfig }) {
  const { t } = useTranslation()
  const fmt = useFormatters()
  const queryClient = useQueryClient()
  const [editing, setEditing] = useState<Entry | 'new' | null>(null)
  const [notice, setNotice] = useState<string | null>(null)
  const p = config.i18nPrefix

  const columns = [
    'id',
    'name',
    'is_active',
    config.hasCode && 'code',
    config.hasDescription && 'description',
    config.hasOrganization && 'organization_id',
    ...config.usage.map((u) => `${u.relation}(count)`),
  ]
    .filter(Boolean)
    .join(', ')

  const entries = useQuery({
    queryKey: ['admin-catalog', config.table],
    queryFn: async () => {
      const { data, error } = await supabase.from(config.table).select(columns)
      if (error) throw error
      return data as unknown as Entry[]
    },
  })

  const organizations = useQuery({
    queryKey: ['organization-options'],
    enabled: config.hasOrganization,
    queryFn: async () => {
      const { data, error } = await supabase.from('organizations').select('id, name').order('name').limit(1000)
      if (error) throw error
      return data as { id: string; name: string }[]
    },
  })

  const usageOf = (entry: Entry) =>
    config.usage.map((u) => ({ ...u, count: (entry[u.relation] as { count: number }[] | undefined)?.[0]?.count ?? 0 }))
  const totalUsage = (entry: Entry) => usageOf(entry).reduce((sum, u) => sum + u.count, 0)

  const sorted = [...(entries.data ?? [])].sort((a, b) =>
    config.hasCode ? (a.code ?? '').localeCompare(b.code ?? '') : fmt.localized(a.name).localeCompare(fmt.localized(b.name)),
  )

  const refresh = () => {
    void queryClient.invalidateQueries({ queryKey: ['admin-catalog', config.table] })
    void queryClient.invalidateQueries({ queryKey: ['catalog', config.table] })
  }

  const toggleActive = useMutation({
    mutationFn: async (entry: Entry) => {
      const { error } = await supabase.from(config.table).update({ is_active: !entry.is_active }).eq('id', entry.id)
      if (error) throw error
    },
    onSuccess: refresh,
  })
  const remove = useMutation({
    mutationFn: async (id: string) => {
      const { error } = await supabase.from(config.table).delete().eq('id', id)
      if (error) throw error
    },
    onSuccess: () => {
      setNotice(t('catalogs.deleted'))
      refresh()
    },
  })
  const error = toggleActive.error ?? remove.error

  const orgName = (id: string | null | undefined) => organizations.data?.find((o) => o.id === id)?.name

  return (
    <section className="flex flex-col gap-3">
      <SettingsNav />
      <PageHeader
        title={t(`${p}.title`)}
        actions={
          editing === null && (
            <Button
              onClick={() => {
                setNotice(null)
                setEditing('new')
              }}
            >
              + {t(`${p}.new`)}
            </Button>
          )
        }
      />
      <p className="text-xs text-slate-600">{t(`${p}.description`)}</p>
      {notice && <Alert tone="success">{notice}</Alert>}
      {error && <Alert tone="error">{t('app.error', { message: error.message })}</Alert>}

      {editing !== null && (
        <EntryEditor
          key={editing === 'new' ? 'new' : editing.id}
          config={config}
          entry={editing === 'new' ? null : editing}
          organizations={organizations.data ?? []}
          onCancel={() => setEditing(null)}
          onSaved={() => {
            setEditing(null)
            setNotice(t('common.saved'))
            refresh()
          }}
        />
      )}

      {entries.isLoading && <p className="text-xs">{t('app.loading')}</p>}
      {entries.data &&
        (sorted.length === 0 ? (
          <p className="text-xs text-slate-600">{t('catalogs.empty')}</p>
        ) : (
          <Table
            columns={[
              ...(config.hasCode ? [t('tags.code')] : []),
              t('tags.name'),
              ...(config.hasOrganization ? [t('catalogs.organization')] : []),
              ...config.usage.map((u) => t(u.labelKey)),
              '',
              '',
            ]}
          >
            {sorted.map((entry) => (
              <tr key={entry.id} className={entry.is_active ? '' : 'text-slate-400'}>
                {config.hasCode && <Td className="font-mono">{entry.code}</Td>}
                <Td>
                  <div className="font-medium">{fmt.localized(entry.name)}</div>
                  {config.hasDescription && entry.description && (
                    <div className="line-clamp-1 text-[11px] text-slate-500">{fmt.localized(entry.description)}</div>
                  )}
                </Td>
                {config.hasOrganization && <Td>{orgName(entry.organization_id) ?? '—'}</Td>}
                {usageOf(entry).map((u) => (
                  <Td key={u.relation} className="tabular-nums">
                    {u.count}
                  </Td>
                ))}
                <Td>{!entry.is_active && <Badge>{t('tags.inactive')}</Badge>}</Td>
                <Td className="text-right whitespace-nowrap">
                  <Button
                    variant="ghost"
                    onClick={() => {
                      setNotice(null)
                      setEditing(entry)
                    }}
                  >
                    {t('common.edit')}
                  </Button>
                  <Button variant="ghost" onClick={() => toggleActive.mutate(entry)}>
                    {entry.is_active ? t('tags.deactivate') : t('tags.activate')}
                  </Button>
                  <DeleteButton
                    disabled={totalUsage(entry) > 0}
                    title={totalUsage(entry) > 0 ? t('catalogs.inUse') : undefined}
                    onConfirm={() => remove.mutate(entry.id)}
                  />
                </Td>
              </tr>
            ))}
          </Table>
        ))}
    </section>
  )
}

function DeleteButton({ disabled, title, onConfirm }: { disabled: boolean; title?: string; onConfirm: () => void }) {
  const { t } = useTranslation()
  const [confirming, setConfirming] = useState(false)
  if (confirming) {
    return (
      <span className="inline-flex items-center gap-1">
        <Button variant="danger" onClick={onConfirm}>
          {t('common.confirmDelete')}
        </Button>
        <Button variant="ghost" onClick={() => setConfirming(false)}>
          {t('app.cancel')}
        </Button>
      </span>
    )
  }
  return (
    <Button variant="ghost" className="text-red-700" disabled={disabled} title={title} onClick={() => setConfirming(true)}>
      {t('common.delete')}
    </Button>
  )
}

function EntryEditor({
  config,
  entry,
  organizations,
  onCancel,
  onSaved,
}: {
  config: CatalogConfig
  entry: Entry | null
  organizations: { id: string; name: string }[]
  onCancel: () => void
  onSaved: () => void
}) {
  const { t } = useTranslation()
  const [form, setForm] = useState<EntryForm>(() => ({
    code: entry?.code ?? '',
    name: { ...emptyLocalized(), ...(entry?.name ?? {}) },
    description: { ...emptyLocalized(), ...(entry?.description ?? {}) },
    organization_id: entry?.organization_id ?? '',
    is_active: entry?.is_active ?? true,
  }))

  const save = useMutation({
    mutationFn: async () => {
      const name = cleanLocalized(form.name)
      if (!name?.en) throw new Error(t('tags.nameRequired'))
      const payload: Record<string, unknown> = { name, is_active: form.is_active }
      if (config.hasCode) payload.code = form.code.trim()
      if (config.hasDescription) payload.description = cleanLocalized(form.description)
      if (config.hasOrganization) payload.organization_id = form.organization_id || null
      const { error } = entry
        ? await supabase.from(config.table).update(payload).eq('id', entry.id)
        : await supabase.from(config.table).insert(payload)
      if (error) throw error.code === '23505' ? new Error(t('tags.codeTaken')) : error
    },
    onSuccess: onSaved,
  })

  const setLocalized = (field: 'name' | 'description', locale: string, value: string) =>
    setForm((f) => ({ ...f, [field]: { ...f[field], [locale]: value } }))

  function submit(e: FormEvent) {
    e.preventDefault()
    save.mutate()
  }

  return (
    <Card title={entry ? t('catalogs.editTitle') : t(`${config.i18nPrefix}.new`)} className="border-brand">
      <form onSubmit={submit} className="flex flex-col gap-3">
        <div className="flex flex-wrap items-end gap-3">
          {config.hasCode && (
            <Field label={t('tags.code')} hint={t('catalogs.codeHint')}>
              <Input
                required
                maxLength={30}
                pattern="[a-z0-9_\-]+"
                className="w-36 font-mono"
                value={form.code}
                onChange={(e) => setForm({ ...form, code: e.target.value.toLowerCase() })}
              />
            </Field>
          )}
          {config.hasOrganization && (
            <Field label={t('catalogs.organization')} hint={t('catalogs.organizationHint')}>
              <Select value={form.organization_id} onChange={(e) => setForm({ ...form, organization_id: e.target.value })}>
                <option value="">—</option>
                {organizations.map((o) => (
                  <option key={o.id} value={o.id}>
                    {o.name}
                  </option>
                ))}
              </Select>
            </Field>
          )}
          <div className="pb-1">
            <Checkbox
              label={t('catalogs.activeLabel')}
              checked={form.is_active}
              onChange={(e) => setForm({ ...form, is_active: e.target.checked })}
            />
          </div>
        </div>

        <table className="w-full text-left text-xs">
          <thead className="text-slate-600">
            <tr>
              <th className="w-28 py-1 pr-2 font-medium">{t('app.language')}</th>
              <th className="py-1 pr-2 font-medium">{t('tags.name')} *</th>
              {config.hasDescription && <th className="py-1 font-medium">{t('catalogs.descriptionLabel')}</th>}
            </tr>
          </thead>
          <tbody>
            {LOCALES.map((l) => (
              <tr key={l.code} className="align-top">
                <td className="py-1 pr-2 text-slate-600">{l.label}</td>
                <td className="py-1 pr-2">
                  <Input
                    className="w-full"
                    aria-label={`${t('tags.name')} (${l.label})`}
                    required={l.code === 'en'}
                    value={form.name[l.code] ?? ''}
                    onChange={(e) => setLocalized('name', l.code, e.target.value)}
                  />
                </td>
                {config.hasDescription && (
                  <td className="py-1">
                    <Textarea
                      className="w-full"
                      rows={1}
                      aria-label={`${t('catalogs.descriptionLabel')} (${l.label})`}
                      value={form.description[l.code] ?? ''}
                      onChange={(e) => setLocalized('description', l.code, e.target.value)}
                    />
                  </td>
                )}
              </tr>
            ))}
          </tbody>
        </table>
        <p className="text-[11px] text-slate-500">{t('tags.translationsHint')}</p>

        {save.error && <Alert tone="error">{t('app.error', { message: save.error.message })}</Alert>}
        <div className="flex gap-1.5">
          <Button type="submit" disabled={save.isPending}>
            {t('app.save')}
          </Button>
          <Button variant="secondary" onClick={onCancel}>
            {t('app.cancel')}
          </Button>
        </div>
      </form>
    </Card>
  )
}
