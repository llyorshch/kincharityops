import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { useState, type FormEvent } from 'react'
import { useTranslation } from 'react-i18next'
import { Alert, Badge, Button, Card, Checkbox, Field, Input, PageHeader, Table, Td, Textarea } from '@/components/ui'
import { useFormatters } from '@/lib/format'
import { LOCALES } from '@/lib/i18n'
import { supabase } from '@/lib/supabase'
import type { Localized, Tag } from '@/lib/types'
import { SettingsNav } from './SettingsNav'

type TagRow = Tag & { assistance_record_tags: { count: number }[] }

interface TagForm {
  code: string
  name: Localized
  scope: Localized
  description: Localized
  color: string
  is_sensitive: boolean
  is_active: boolean
}

const emptyLocalized = (): Localized => Object.fromEntries(LOCALES.map((l) => [l.code, '']))

const EMPTY: TagForm = {
  code: '',
  name: emptyLocalized(),
  scope: emptyLocalized(),
  description: emptyLocalized(),
  color: '#E2E8F0',
  is_sensitive: false,
  is_active: true,
}

/** Drops empty translations; stores NULL when nothing is filled in. */
const cleanLocalized = (value: Localized) => {
  const entries = Object.entries(value).filter(([, v]) => v.trim())
  return entries.length ? Object.fromEntries(entries.map(([k, v]) => [k, v.trim()])) : null
}

export function TagsPage() {
  const { t } = useTranslation()
  const fmt = useFormatters()
  const queryClient = useQueryClient()
  const [editing, setEditing] = useState<TagRow | 'new' | null>(null)
  const [notice, setNotice] = useState<string | null>(null)

  const tags = useQuery({
    queryKey: ['admin-tags'],
    queryFn: async () => {
      const { data, error } = await supabase
        .from('tags')
        .select('*, assistance_record_tags(count)')
        .order('sort_order')
        .order('code')
      if (error) throw error
      return data as TagRow[]
    },
  })

  const refresh = () => {
    void queryClient.invalidateQueries({ queryKey: ['admin-tags'] })
    void queryClient.invalidateQueries({ queryKey: ['catalog', 'tags'] })
  }

  const update = useMutation({
    mutationFn: async ({ id, values }: { id: string; values: Partial<Tag> }) => {
      const { error } = await supabase.from('tags').update(values).eq('id', id)
      if (error) throw error
    },
    onSuccess: refresh,
  })

  const remove = useMutation({
    mutationFn: async (id: string) => {
      const { error } = await supabase.from('tags').delete().eq('id', id)
      if (error) throw error
    },
    onSuccess: () => {
      setNotice(t('tags.deleted'))
      refresh()
    },
  })

  /** Swaps the position of two neighbouring tags. */
  const move = useMutation({
    mutationFn: async ({ index, direction }: { index: number; direction: -1 | 1 }) => {
      const rows = tags.data!
      const reordered = [...rows]
      const [item] = reordered.splice(index, 1)
      reordered.splice(index + direction, 0, item)
      // Renumber everything so the order is stable even if sort_order values were duplicated.
      const results = await Promise.all(
        reordered.map((tag, i) =>
          tag.sort_order === i ? null : supabase.from('tags').update({ sort_order: i }).eq('id', tag.id),
        ),
      )
      const failed = results.find((r) => r?.error)
      if (failed?.error) throw failed.error
    },
    onSuccess: refresh,
  })

  const usage = (tag: TagRow) => tag.assistance_record_tags[0]?.count ?? 0
  const error = update.error ?? remove.error ?? move.error

  return (
    <section className="flex flex-col gap-3">
      <SettingsNav />
      <PageHeader
        title={t('tags.title')}
        actions={
          editing === null && (
            <Button
              onClick={() => {
                setNotice(null)
                setEditing('new')
              }}
            >
              + {t('tags.new')}
            </Button>
          )
        }
      />
      <p className="text-xs text-slate-600">{t('tags.description')}</p>
      {notice && <Alert tone="success">{notice}</Alert>}
      {error && <Alert tone="error">{t('app.error', { message: error.message })}</Alert>}

      {editing !== null && (
        <TagEditor
          key={editing === 'new' ? 'new' : editing.id}
          tag={editing === 'new' ? null : editing}
          usage={editing === 'new' ? 0 : usage(editing)}
          nextSortOrder={tags.data?.length ?? 0}
          onCancel={() => setEditing(null)}
          onSaved={() => {
            setEditing(null)
            setNotice(t('common.saved'))
            refresh()
          }}
        />
      )}

      {tags.isLoading && <p className="text-xs">{t('app.loading')}</p>}
      {tags.data && (
        <Table
          columns={[
            t('tags.order'),
            t('tags.code'),
            t('tags.name'),
            t('tags.scope'),
            t('tags.flags'),
            t('tags.usage'),
            '',
          ]}
        >
          {tags.data.map((tag, index) => (
            <tr key={tag.id} className={tag.is_active ? '' : 'text-slate-400'}>
              <Td className="whitespace-nowrap">
                <Button
                  variant="ghost"
                  aria-label={t('tags.moveUp')}
                  disabled={index === 0 || move.isPending}
                  onClick={() => move.mutate({ index, direction: -1 })}
                >
                  ↑
                </Button>
                <Button
                  variant="ghost"
                  aria-label={t('tags.moveDown')}
                  disabled={index === tags.data.length - 1 || move.isPending}
                  onClick={() => move.mutate({ index, direction: 1 })}
                >
                  ↓
                </Button>
              </Td>
              <Td>
                <span className="rounded px-1.5 py-px font-medium text-slate-900" style={{ backgroundColor: tag.color ?? '#e2e8f0' }}>
                  {tag.code}
                </span>
              </Td>
              <Td>
                <div className="font-medium">{fmt.localized(tag.name)}</div>
                {tag.description && <div className="line-clamp-1 text-[11px] text-slate-500">{fmt.localized(tag.description)}</div>}
              </Td>
              <Td>{fmt.localized(tag.scope) || '—'}</Td>
              <Td>
                <div className="flex gap-1">
                  {tag.is_sensitive && <Badge className="bg-red-100 text-red-900">🔒 {t('tags.sensitive')}</Badge>}
                  {!tag.is_active && <Badge>{t('tags.inactive')}</Badge>}
                </div>
              </Td>
              <Td className="tabular-nums">{usage(tag)}</Td>
              <Td className="text-right whitespace-nowrap">
                <Button
                  variant="ghost"
                  onClick={() => {
                    setNotice(null)
                    setEditing(tag)
                  }}
                >
                  {t('common.edit')}
                </Button>
                <Button
                  variant="ghost"
                  onClick={() => update.mutate({ id: tag.id, values: { is_active: !tag.is_active } })}
                >
                  {tag.is_active ? t('tags.deactivate') : t('tags.activate')}
                </Button>
                <DeleteTagButton
                  disabled={usage(tag) > 0}
                  title={usage(tag) > 0 ? t('tags.inUse') : undefined}
                  onConfirm={() => remove.mutate(tag.id)}
                />
              </Td>
            </tr>
          ))}
        </Table>
      )}
    </section>
  )
}

function DeleteTagButton({ disabled, title, onConfirm }: { disabled: boolean; title?: string; onConfirm: () => void }) {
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

function TagEditor({
  tag,
  usage,
  nextSortOrder,
  onCancel,
  onSaved,
}: {
  tag: Tag | null
  usage: number
  nextSortOrder: number
  onCancel: () => void
  onSaved: () => void
}) {
  const { t } = useTranslation()
  const [form, setForm] = useState<TagForm>(() =>
    tag
      ? {
          code: tag.code,
          name: { ...emptyLocalized(), ...tag.name },
          scope: { ...emptyLocalized(), ...(tag.scope ?? {}) },
          description: { ...emptyLocalized(), ...(tag.description ?? {}) },
          color: (tag.color ?? '#E2E8F0').toUpperCase(),
          is_sensitive: tag.is_sensitive,
          is_active: tag.is_active,
        }
      : EMPTY,
  )

  const save = useMutation({
    mutationFn: async () => {
      const name = cleanLocalized(form.name)
      if (!name?.en) throw new Error(t('tags.nameRequired'))
      const payload = {
        code: form.code.trim(),
        name,
        scope: cleanLocalized(form.scope),
        description: cleanLocalized(form.description),
        color: form.color,
        is_sensitive: form.is_sensitive,
        is_active: form.is_active,
      }
      const { error } = tag
        ? await supabase.from('tags').update(payload).eq('id', tag.id)
        : await supabase.from('tags').insert({ ...payload, sort_order: nextSortOrder })
      if (error) throw error.code === '23505' ? new Error(t('tags.codeTaken')) : error
    },
    onSuccess: onSaved,
  })

  const setLocalized = (field: 'name' | 'scope' | 'description', locale: string, value: string) =>
    setForm((f) => ({ ...f, [field]: { ...f[field], [locale]: value } }))

  const sensitivityChanged = tag !== null && usage > 0 && tag.is_sensitive !== form.is_sensitive

  function submit(e: FormEvent) {
    e.preventDefault()
    save.mutate()
  }

  return (
    <Card title={tag ? t('tags.editTitle', { code: tag.code }) : t('tags.new')} className="border-brand">
      <form onSubmit={submit} className="flex flex-col gap-3">
        <div className="flex flex-wrap items-end gap-3">
          <Field label={t('tags.code')} hint={t('tags.codeHint')}>
            <Input required maxLength={10} className="w-24" value={form.code} onChange={(e) => setForm({ ...form, code: e.target.value })} />
          </Field>
          <Field label={t('tags.color')}>
            <div className="flex items-center gap-1.5">
              <input
                type="color"
                aria-label={t('tags.color')}
                className="h-7 w-10 cursor-pointer rounded border border-slate-300"
                value={form.color}
                onChange={(e) => setForm({ ...form, color: e.target.value.toUpperCase() })}
              />
              <span className="rounded px-1.5 py-px text-xs font-medium" style={{ backgroundColor: form.color }}>
                {form.code || 'A'}
              </span>
            </div>
          </Field>
          <div className="flex flex-col gap-1 pb-1">
            <Checkbox
              label={t('tags.sensitiveLabel')}
              checked={form.is_sensitive}
              onChange={(e) => setForm({ ...form, is_sensitive: e.target.checked })}
            />
            <Checkbox label={t('tags.activeLabel')} checked={form.is_active} onChange={(e) => setForm({ ...form, is_active: e.target.checked })} />
          </div>
        </div>
        <p className="text-[11px] text-slate-500">{t('tags.sensitiveHint')}</p>
        {sensitivityChanged && <Alert tone="warning">{t('tags.sensitivityWarning', { count: usage })}</Alert>}

        <div className="overflow-x-auto">
          <table className="w-full text-left text-xs">
            <thead className="text-slate-600">
              <tr>
                <th className="w-28 py-1 pr-2 font-medium">{t('app.language')}</th>
                <th className="py-1 pr-2 font-medium">{t('tags.name')} *</th>
                <th className="py-1 pr-2 font-medium">{t('tags.scope')}</th>
                <th className="py-1 font-medium">{t('tags.descriptionLabel')}</th>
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
                  <td className="py-1 pr-2">
                    <Input
                      className="w-full"
                      aria-label={`${t('tags.scope')} (${l.label})`}
                      value={form.scope[l.code] ?? ''}
                      onChange={(e) => setLocalized('scope', l.code, e.target.value)}
                    />
                  </td>
                  <td className="py-1">
                    <Textarea
                      className="min-h-8 w-full"
                      rows={1}
                      aria-label={`${t('tags.descriptionLabel')} (${l.label})`}
                      value={form.description[l.code] ?? ''}
                      onChange={(e) => setLocalized('description', l.code, e.target.value)}
                    />
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
          <p className="mt-1 text-[11px] text-slate-500">{t('tags.translationsHint')}</p>
        </div>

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
