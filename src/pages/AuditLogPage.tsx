import { keepPreviousData, useQuery } from '@tanstack/react-query'
import { Fragment, useState } from 'react'
import { useTranslation } from 'react-i18next'
import { Alert, Badge, Button, Field, Input, PageHeader, Select, Table, Td, Toolbar } from '@/components/ui'
import { useFormatters } from '@/lib/format'
import { Pagination, usePagination } from '@/lib/pagination'
import { supabase } from '@/lib/supabase'
import { SettingsNav } from './SettingsNav'

interface AuditEntry {
  id: number
  table_name: string
  record_id: string | null
  action: 'INSERT' | 'UPDATE' | 'DELETE'
  changed_by: string | null
  changed_at: string
  old_data: Record<string, unknown> | null
  new_data: Record<string, unknown> | null
}

const AUDITED_TABLES = [
  'members',
  'member_private',
  'family_members',
  'membership_fees',
  'member_cards',
  'member_special_zones',
  'member_duplicate_dismissals',
  'contacts',
  'contact_private',
  'assistance_records',
  'assistance_record_private',
  'assistance_record_tags',
  'assistance_record_referrals',
  'organizations',
  'organization_contacts',
  'gdpr_requests',
  'profiles',
  'instance_settings',
  'tags',
  'regions',
  'special_zones',
  'referral_bodies',
]
const IGNORED_FIELDS = new Set(['updated_at', 'updated_by', 'created_at', 'created_by'])
const ACTION_STYLES = {
  INSERT: 'bg-emerald-50 text-emerald-800',
  UPDATE: 'bg-sky-50 text-sky-800',
  DELETE: 'bg-red-50 text-red-800',
}

const isRedacted = (data: Record<string, unknown> | null) => data?.redacted === true
const show = (v: unknown) => (v === null || v === undefined ? '—' : typeof v === 'object' ? JSON.stringify(v) : String(v))

/** Field-level changes of an entry: for updates only the fields that changed. */
function auditChanges(entry: Pick<AuditEntry, 'action' | 'old_data' | 'new_data'>) {
  const before = entry.old_data ?? {}
  const after = entry.new_data ?? {}
  const keys = [...new Set([...Object.keys(before), ...Object.keys(after)])].filter((k) => !IGNORED_FIELDS.has(k))
  return keys
    .filter((k) => entry.action !== 'UPDATE' || JSON.stringify(before[k]) !== JSON.stringify(after[k]))
    .map((k) => ({ field: k, before: before[k], after: after[k] }))
}

export function AuditLogPage() {
  const { t } = useTranslation()
  const fmt = useFormatters()
  const pager = usePagination()
  const [table, setTable] = useState('')
  const [action, setAction] = useState('')
  const [userId, setUserId] = useState('')
  const [from, setFrom] = useState('')
  const [to, setTo] = useState('')
  const [recordId, setRecordId] = useState('')
  const [open, setOpen] = useState<number | null>(null)
  const reset = () => pager.resetPage()

  const users = useQuery({
    queryKey: ['profiles'],
    queryFn: async () => {
      const { data, error } = await supabase.from('profiles').select('id, email, full_name').order('email')
      if (error) throw error
      return data as { id: string; email: string; full_name: string | null }[]
    },
  })
  const userName = (id: string | null) => {
    if (!id) return t('audit.system')
    const u = users.data?.find((p) => p.id === id)
    return u ? (u.full_name ?? u.email) : id.slice(0, 8)
  }

  const entries = useQuery({
    queryKey: ['audit-log', table, action, userId, from, to, recordId.trim(), pager.page, pager.pageSize],
    placeholderData: keepPreviousData,
    queryFn: async () => {
      let q = supabase.from('audit_log').select('*', { count: 'exact' })
      if (table) q = q.eq('table_name', table)
      if (action) q = q.eq('action', action)
      if (userId) q = q.eq('changed_by', userId)
      if (from) q = q.gte('changed_at', from)
      if (to) q = q.lt('changed_at', `${to}T23:59:59.999`)
      if (recordId.trim()) q = q.eq('record_id', recordId.trim())
      const { data, error, count } = await q.order('changed_at', { ascending: false }).range(...pager.range)
      if (error) throw error
      return { rows: data as AuditEntry[], total: count ?? 0 }
    },
  })

  return (
    <section className="flex flex-col gap-3">
      <SettingsNav />
      <PageHeader title={t('audit.title')} />
      <p className="text-xs text-slate-600">{t('audit.intro')}</p>
      <Toolbar>
        <Field label={t('audit.table')}>
          <Select value={table} onChange={(e) => (setTable(e.target.value), reset())}>
            <option value="">{t('audit.allTables')}</option>
            {AUDITED_TABLES.map((name) => (
              <option key={name} value={name}>
                {name}
              </option>
            ))}
          </Select>
        </Field>
        <Field label={t('audit.action')}>
          <Select value={action} onChange={(e) => (setAction(e.target.value), reset())}>
            <option value="">{t('audit.allActions')}</option>
            {(['INSERT', 'UPDATE', 'DELETE'] as const).map((a) => (
              <option key={a} value={a}>
                {t(`audit.actions.${a}`)}
              </option>
            ))}
          </Select>
        </Field>
        <Field label={t('audit.user')}>
          <Select value={userId} onChange={(e) => (setUserId(e.target.value), reset())}>
            <option value="">{t('audit.allUsers')}</option>
            {users.data?.map((u) => (
              <option key={u.id} value={u.id}>
                {u.full_name ?? u.email}
              </option>
            ))}
          </Select>
        </Field>
        <Field label={t('audit.from')}>
          <Input type="date" value={from} onChange={(e) => (setFrom(e.target.value), reset())} />
        </Field>
        <Field label={t('audit.to')}>
          <Input type="date" value={to} onChange={(e) => (setTo(e.target.value), reset())} />
        </Field>
        <Field label={t('audit.recordId')}>
          <Input className="w-72" value={recordId} onChange={(e) => (setRecordId(e.target.value), reset())} />
        </Field>
      </Toolbar>

      {entries.error && <Alert tone="error">{t('app.error', { message: entries.error.message })}</Alert>}
      {entries.data &&
        (entries.data.rows.length === 0 ? (
          <p className="text-xs text-slate-600">{t('audit.empty')}</p>
        ) : (
          <Table columns={[t('audit.when'), t('audit.user'), t('audit.action'), t('audit.table'), t('audit.changes'), '']}>
            {entries.data.rows.map((e) => {
              const redacted = isRedacted(e.old_data) || isRedacted(e.new_data)
              const changes = redacted ? [] : auditChanges(e)
              return (
                <Fragment key={e.id}>
                  <tr>
                    <Td className="whitespace-nowrap tabular-nums">{fmt.dateTime(e.changed_at)}</Td>
                    <Td>{userName(e.changed_by)}</Td>
                    <Td>
                      <Badge className={ACTION_STYLES[e.action]}>{t(`audit.actions.${e.action}`)}</Badge>
                    </Td>
                    <Td>
                      {e.table_name}
                      {e.record_id && (
                        <button
                          type="button"
                          className="block font-mono text-[10px] text-slate-500 hover:underline"
                          title={t('audit.filterRecord')}
                          onClick={() => (setRecordId(e.record_id!), reset())}
                        >
                          {e.record_id}
                        </button>
                      )}
                    </Td>
                    <Td className="text-slate-600">
                      {redacted ? (
                        <span className="italic">{t('audit.redacted')}</span>
                      ) : (
                        <span className="line-clamp-1">{changes.map((c) => c.field).join(', ') || '—'}</span>
                      )}
                    </Td>
                    <Td className="text-right">
                      {changes.length > 0 && (
                        <Button variant="ghost" onClick={() => setOpen(open === e.id ? null : e.id)}>
                          {open === e.id ? t('audit.hide') : t('audit.details')}
                        </Button>
                      )}
                    </Td>
                  </tr>
                  {open === e.id && (
                    <tr>
                      <td colSpan={6} className="bg-slate-50 px-2 py-1.5">
                        <dl className="grid grid-cols-[auto_1fr] gap-x-3 gap-y-0.5 text-[11px]">
                          {changes.map((c) => (
                            <div key={c.field} className="contents">
                              <dt className="font-mono text-slate-500">{c.field}</dt>
                              <dd className="break-all">
                                {e.action === 'UPDATE' ? (
                                  <>
                                    <span className="text-red-800 line-through">{show(c.before)}</span> →{' '}
                                    <span className="text-emerald-800">{show(c.after)}</span>
                                  </>
                                ) : (
                                  show(e.action === 'DELETE' ? c.before : c.after)
                                )}
                              </dd>
                            </div>
                          ))}
                        </dl>
                      </td>
                    </tr>
                  )}
                </Fragment>
              )
            })}
          </Table>
        ))}
      {entries.data && (
        <Pagination
          page={pager.page}
          pageSize={pager.pageSize}
          total={entries.data.total}
          onPageChange={pager.setPage}
          onPageSizeChange={pager.setPageSize}
        />
      )}
    </section>
  )
}
