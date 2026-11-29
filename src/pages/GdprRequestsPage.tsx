import { keepPreviousData, useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { useState, type FormEvent } from 'react'
import { useTranslation } from 'react-i18next'
import { Link } from 'react-router'
import { MemberPicker, type MemberOption } from '@/components/MemberPicker'
import { Alert, Badge, Button, Card, Field, Input, PageHeader, Select, Table, Td, Textarea, Toolbar } from '@/components/ui'
import { useAuth } from '@/lib/auth'
import { daysUntil, today, useFormatters } from '@/lib/format'
import { erasePersonalData, exportPersonalData } from '@/lib/gdpr'
import { Pagination, usePagination } from '@/lib/pagination'
import { supabase } from '@/lib/supabase'
import {
  CHANNELS,
  GDPR_REQUEST_KINDS,
  GDPR_REQUEST_STATUSES,
  hasRole,
  type Channel,
  type GdprRequestKind,
  type GdprRequestStatus,
} from '@/lib/types'

interface GdprRequest {
  id: string
  request_number: number
  kind: GdprRequestKind
  status: GdprRequestStatus
  received_on: string
  due_on: string
  completed_on: string | null
  member_id: string | null
  contact_id: string | null
  subject_reference: string
  channel: Channel | null
  notes: string | null
  members: { member_number: number; erased_at: string | null } | null
}

const STATUS_STYLES: Record<GdprRequestStatus, string> = {
  open: 'bg-amber-100 text-amber-900',
  completed: 'bg-emerald-100 text-emerald-900',
  rejected: 'bg-slate-100 text-slate-700',
}

export function GdprRequestsPage() {
  const { t } = useTranslation()
  const fmt = useFormatters()
  const pager = usePagination()
  const [status, setStatus] = useState<GdprRequestStatus | ''>('open')
  const [creating, setCreating] = useState(false)

  const requests = useQuery({
    queryKey: ['gdpr-requests', status, pager.page, pager.pageSize],
    placeholderData: keepPreviousData,
    queryFn: async () => {
      let q = supabase.from('gdpr_requests').select('*, members(member_number, erased_at)', { count: 'exact' })
      if (status) q = q.eq('status', status)
      const { data, error, count } = await q
        .order('status')
        .order('due_on')
        .order('request_number', { ascending: false })
        .range(...pager.range)
      if (error) throw error
      return { rows: data as GdprRequest[], total: count ?? 0 }
    },
  })

  return (
    <section className="flex flex-col gap-3">
      <PageHeader
        title={t('gdpr.requestsTitle')}
        actions={!creating && <Button onClick={() => setCreating(true)}>+ {t('gdpr.newRequest')}</Button>}
      />
      <p className="text-xs text-slate-600">{t('gdpr.requestsIntro')}</p>
      {creating && <NewRequestForm onDone={() => setCreating(false)} />}
      <Toolbar>
        <Select
          aria-label={t('gdpr.status')}
          value={status}
          onChange={(e) => {
            setStatus(e.target.value as GdprRequestStatus | '')
            pager.resetPage()
          }}
        >
          {GDPR_REQUEST_STATUSES.map((s) => (
            <option key={s} value={s}>
              {t(`enums.gdprRequestStatus.${s}`)}
            </option>
          ))}
          <option value="">{t('filters.allStatuses')}</option>
        </Select>
      </Toolbar>
      {requests.error && <Alert tone="error">{t('app.error', { message: requests.error.message })}</Alert>}
      {requests.data &&
        (requests.data.rows.length === 0 ? (
          <p className="text-xs text-slate-600">{t('gdpr.noRequests')}</p>
        ) : (
          <Table
            columns={[
              t('members.numberShort'),
              t('gdpr.kind'),
              t('gdpr.subject'),
              t('gdpr.receivedOn'),
              t('gdpr.dueOn'),
              t('gdpr.status'),
              '',
            ]}
          >
            {requests.data.rows.map((r) => (
              <RequestRow key={r.id} request={r} fmt={fmt} />
            ))}
          </Table>
        ))}
      {requests.data && (
        <Pagination
          page={pager.page}
          pageSize={pager.pageSize}
          total={requests.data.total}
          onPageChange={pager.setPage}
          onPageSizeChange={pager.setPageSize}
        />
      )}
    </section>
  )
}

function RequestRow({ request: r, fmt }: { request: GdprRequest; fmt: ReturnType<typeof useFormatters> }) {
  const { t } = useTranslation()
  const queryClient = useQueryClient()
  const { profile } = useAuth()
  const isAdmin = hasRole(profile?.role, 'admin')
  const [confirmErase, setConfirmErase] = useState(false)
  const days = daysUntil(r.due_on)
  const refresh = () => void queryClient.invalidateQueries({ queryKey: ['gdpr-requests'] })
  const target = r.member_id
    ? { kind: 'member' as const, id: r.member_id, number: r.members?.member_number ?? 0 }
    : null
  const erased = !!r.members?.erased_at

  const setStatus = useMutation({
    mutationFn: async (status: GdprRequestStatus) => {
      const { error } = await supabase
        .from('gdpr_requests')
        .update({ status, completed_on: status === 'open' ? null : today() })
        .eq('id', r.id)
      if (error) throw error
    },
    onSuccess: refresh,
  })
  const exportData = useMutation({ mutationFn: () => exportPersonalData(target!.kind, target!.id, target!.number) })
  const erase = useMutation({
    mutationFn: () => erasePersonalData(target!.kind, target!.id, r.id),
    onSuccess: () => {
      setConfirmErase(false)
      refresh()
      void queryClient.invalidateQueries({ queryKey: ['members'] })
    },
  })
  const error = setStatus.error ?? exportData.error ?? erase.error

  return (
    <>
      <tr>
        <Td className="tabular-nums">{r.request_number}</Td>
        <Td>{t(`enums.gdprRequestKind.${r.kind}`)}</Td>
        <Td>
          {target ? (
            <Link to={`/members/${target.id}`} className="text-brand hover:underline">
              {r.subject_reference}
            </Link>
          ) : (
            r.subject_reference
          )}
          {r.notes && <span className="block text-[11px] text-slate-500">{r.notes}</span>}
        </Td>
        <Td className="whitespace-nowrap">{fmt.date(r.received_on)}</Td>
        <Td className="whitespace-nowrap">
          {fmt.date(r.due_on)}
          {r.status === 'open' && (
            <span className={`block text-[11px] ${days < 0 ? 'font-medium text-red-700' : days <= 7 ? 'text-amber-800' : 'text-slate-500'}`}>
              {days < 0 ? t('gdpr.overdueBy', { count: -days }) : t('gdpr.daysLeft', { count: days })}
            </span>
          )}
        </Td>
        <Td>
          <Badge className={STATUS_STYLES[r.status]}>{t(`enums.gdprRequestStatus.${r.status}`)}</Badge>
          {r.completed_on && <span className="block text-[11px] text-slate-500">{fmt.date(r.completed_on)}</span>}
        </Td>
        <Td className="whitespace-nowrap text-right">
          {r.status === 'open' && (
            <span className="flex flex-wrap justify-end gap-1">
              {target && !erased && ['access', 'portability'].includes(r.kind) && (
                <Button variant="secondary" onClick={() => exportData.mutate()} disabled={exportData.isPending}>
                  ⤓ {t('gdpr.export')}
                </Button>
              )}
              {target && !erased && r.kind === 'erasure' && isAdmin && (
                <Button variant="danger" onClick={() => setConfirmErase(true)}>
                  {t('gdpr.erase')}
                </Button>
              )}
              <Button variant="secondary" onClick={() => setStatus.mutate('completed')}>
                {t('gdpr.markCompleted')}
              </Button>
              <Button variant="ghost" onClick={() => setStatus.mutate('rejected')}>
                {t('gdpr.markRejected')}
              </Button>
            </span>
          )}
        </Td>
      </tr>
      {(confirmErase || error) && (
        <tr>
          <td colSpan={7} className="px-2 pb-2">
            {confirmErase && (
              <div className="flex flex-wrap items-center gap-1.5 rounded-md border border-red-200 bg-red-50 p-2 text-xs text-red-900">
                {t('gdpr.eraseMemberWarning')}
                <Button variant="danger" onClick={() => erase.mutate()} disabled={erase.isPending}>
                  {t('gdpr.confirmErase')}
                </Button>
                <Button variant="secondary" onClick={() => setConfirmErase(false)}>
                  {t('app.cancel')}
                </Button>
              </div>
            )}
            {error && <Alert tone="error">{t('app.error', { message: error.message })}</Alert>}
          </td>
        </tr>
      )}
    </>
  )
}

function NewRequestForm({ onDone }: { onDone: () => void }) {
  const { t } = useTranslation()
  const queryClient = useQueryClient()
  const [kind, setKind] = useState<GdprRequestKind>('access')
  const [receivedOn, setReceivedOn] = useState(today())
  const [member, setMember] = useState<MemberOption | null>(null)
  const [reference, setReference] = useState('')
  const [channel, setChannel] = useState<Channel | ''>('email')
  const [notes, setNotes] = useState('')

  const save = useMutation({
    mutationFn: async () => {
      const { error } = await supabase.from('gdpr_requests').insert({
        kind,
        received_on: receivedOn,
        member_id: member?.id ?? null,
        subject_reference: reference.trim() || (member ? `${t('duplicates.memberLabel', { number: member.member_number })}` : ''),
        channel: channel || null,
        notes: notes.trim() || null,
      })
      if (error) throw error
    },
    onSuccess: () => {
      void queryClient.invalidateQueries({ queryKey: ['gdpr-requests'] })
      onDone()
    },
  })

  function submit(e: FormEvent) {
    e.preventDefault()
    save.mutate()
  }

  return (
    <Card title={t('gdpr.newRequest')}>
      <form onSubmit={submit} className="grid gap-2 sm:grid-cols-4">
        <Field label={t('gdpr.kind')}>
          <Select value={kind} onChange={(e) => setKind(e.target.value as GdprRequestKind)}>
            {GDPR_REQUEST_KINDS.map((k) => (
              <option key={k} value={k}>
                {t(`enums.gdprRequestKind.${k}`)}
              </option>
            ))}
          </Select>
        </Field>
        <Field label={t('gdpr.receivedOn')}>
          <Input type="date" required max={today()} value={receivedOn} onChange={(e) => setReceivedOn(e.target.value)} />
        </Field>
        <Field label={t('gdpr.channel')}>
          <Select value={channel} onChange={(e) => setChannel(e.target.value as Channel | '')}>
            <option value="">—</option>
            {CHANNELS.map((c) => (
              <option key={c} value={c}>
                {t(`enums.channel.${c}`)}
              </option>
            ))}
          </Select>
        </Field>
        <div />
        <div className="sm:col-span-2">
          <MemberPicker value={member} onChange={setMember} />
        </div>
        <Field label={t('gdpr.subject')} hint={t('gdpr.subjectHint')} className="sm:col-span-2">
          <Input required={!member} value={reference} onChange={(e) => setReference(e.target.value)} />
        </Field>
        <Field label={t('gdpr.notes')} className="sm:col-span-4">
          <Textarea value={notes} onChange={(e) => setNotes(e.target.value)} />
        </Field>
        {save.error && (
          <div className="sm:col-span-4">
            <Alert tone="error">{t('app.error', { message: save.error.message })}</Alert>
          </div>
        )}
        <div className="flex gap-1.5 sm:col-span-4">
          <Button type="submit" disabled={save.isPending}>
            {t('app.save')}
          </Button>
          <Button variant="secondary" onClick={onDone}>
            {t('app.cancel')}
          </Button>
        </div>
      </form>
    </Card>
  )
}
