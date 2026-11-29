import { keepPreviousData, useQuery, useQueryClient } from '@tanstack/react-query'
import { useState } from 'react'
import { useTranslation } from 'react-i18next'
import { Link, useNavigate, useSearchParams } from 'react-router'
import { ChartCard, ColumnChart, StatTile } from '@/components/charts'
import { FeeStateBadge } from '@/components/member/FeesCard'
import { Alert, Button, Checkbox, Input, PageHeader, Select, Table, Td, Toolbar } from '@/components/ui'
import { useAuth } from '@/lib/auth'
import { csvSeparatorFor, downloadCsv, toCsv } from '@/lib/csv'
import { sendFeeReminder } from '@/lib/email'
import { searchTerm, today, useFormatters } from '@/lib/format'
import { Pagination, usePagination } from '@/lib/pagination'
import { supabase } from '@/lib/supabase'
import { useDebounced } from '@/lib/useDebounced'
import { canManageAccounting, FEE_STATES, REMINDABLE_FEE_STATES, type FeeState, type MemberFeeOverview } from '@/lib/types'

type Filter = 'attention' | FeeState | ''

const COLUMNS =
  'id, member_number, first_name, last_name, email, phone, status, joined_on, paid_until, last_paid_on, last_amount, payments, last_reminder_at, fee_state'

export function FeesPage() {
  const { t, i18n } = useTranslation()
  const fmt = useFormatters()
  const navigate = useNavigate()
  const queryClient = useQueryClient()
  const { profile } = useAuth()
  const canEdit = canManageAccounting(profile)
  const [params] = useSearchParams()
  const [filter, setFilter] = useState<Filter>((params.get('state') as Filter | null) ?? 'attention')
  const [search, setSearch] = useState('')
  const term = useDebounced(searchTerm(search))
  const pager = usePagination()
  const [selected, setSelected] = useState<Set<string>>(new Set())
  const [progress, setProgress] = useState<{ done: number; total: number; failed: string[]; captured: number } | null>(null)
  const [year] = useState(() => new Date().getFullYear())

  const filteredQuery = (withCount = false) => {
    let q = supabase.from('member_fee_overview').select(COLUMNS, withCount ? { count: 'exact' } : undefined)
    if (filter === 'attention') q = q.in('fee_state', REMINDABLE_FEE_STATES)
    else if (filter) q = q.eq('fee_state', filter)
    if (term) {
      q = /^\d+$/.test(term)
        ? q.or(`member_number.eq.${term},phone.ilike.%${term}%`)
        : q.or(`first_name.ilike.%${term}%,last_name.ilike.%${term}%,email.ilike.%${term}%`)
    }
    return q
  }

  const summary = useQuery({
    queryKey: ['fees-overview', 'summary', year],
    queryFn: async () => {
      const [states, income] = await Promise.all([
        supabase.from('member_fee_overview').select('fee_state'),
        supabase.rpc('fee_income_summary', { p_from: `${year}-01-01`, p_to: today() }),
      ])
      if (states.error) throw states.error
      if (income.error) throw income.error
      const counts = Object.fromEntries(FEE_STATES.map((s) => [s, 0])) as Record<FeeState, number>
      for (const row of states.data as { fee_state: FeeState }[]) counts[row.fee_state]++
      const months = income.data as { month: string; payments: number; amount: number }[]
      return { counts, months, total: months.reduce((s, m) => s + Number(m.amount), 0) }
    },
  })

  const rows = useQuery({
    queryKey: ['fees-overview', 'list', filter, term, pager.page, pager.pageSize],
    placeholderData: keepPreviousData,
    queryFn: async () => {
      const { data, error, count } = await filteredQuery(true)
        .order('paid_until', { ascending: true, nullsFirst: false })
        .order('member_number')
        .range(...pager.range)
      if (error) throw error
      return { rows: data as unknown as MemberFeeOverview[], total: count ?? 0 }
    },
  })

  async function exportCsv() {
    const { data, error } = await filteredQuery()
      .order('member_number')
      .limit(10000)
    if (error) throw error
    const csv = toCsv(
      data as unknown as MemberFeeOverview[],
      [
        { header: t('members.number'), value: (r) => r.member_number },
        { header: t('members.firstName'), value: (r) => r.first_name },
        { header: t('members.lastName'), value: (r) => r.last_name },
        { header: t('members.email'), value: (r) => r.email },
        { header: t('members.phone'), value: (r) => r.phone },
        { header: t('fees.stateLabel'), value: (r) => t(`fees.state.${r.fee_state}`) },
        { header: t('fees.paidUntilLabel'), value: (r) => r.paid_until },
        { header: t('fees.lastPayment'), value: (r) => r.last_paid_on },
        { header: t('fees.amount'), value: (r) => r.last_amount },
        { header: t('fees.lastReminder'), value: (r) => r.last_reminder_at?.slice(0, 10) },
      ],
      csvSeparatorFor(i18n.resolvedLanguage),
    )
    downloadCsv(`fees-${today()}`, csv)
  }

  const selectable = (r: MemberFeeOverview) => !!r.email && REMINDABLE_FEE_STATES.includes(r.fee_state)
  const pageSelectable = rows.data?.rows.filter(selectable) ?? []
  const allPageSelected = pageSelectable.length > 0 && pageSelectable.every((r) => selected.has(r.id))

  async function sendReminders() {
    const ids = [...selected]
    const state = { done: 0, total: ids.length, failed: [] as string[], captured: 0 }
    setProgress({ ...state })
    for (const id of ids) {
      try {
        const result = await sendFeeReminder(id, i18n.resolvedLanguage ?? 'en')
        if (result.captured) state.captured++
      } catch (err) {
        const row = rows.data?.rows.find((r) => r.id === id)
        state.failed.push(`${row ? `${row.member_number} ${row.first_name} ${row.last_name}` : id}: ${(err as Error).message}`)
      }
      state.done++
      setProgress({ ...state })
    }
    setSelected(new Set())
    void queryClient.invalidateQueries({ queryKey: ['fees-overview'] })
  }

  const counts = summary.data?.counts
  const attention = counts ? counts.overdue + counts.expiring + counts.never_paid : undefined
  const sending = progress !== null && progress.done < progress.total

  return (
    <section className="flex flex-col gap-3">
      <PageHeader
        title={t('fees.pageTitle')}
        actions={
          <Button variant="secondary" onClick={() => void exportCsv()}>
            ⤓ CSV
          </Button>
        }
      />
      <p className="text-xs text-slate-600">{canEdit ? t('fees.pageIntro') : t('fees.readOnlyHint')}</p>

      <div className="grid gap-2 sm:grid-cols-2 lg:grid-cols-5">
        <StatTile label={t('fees.tiles.current')} value={counts?.current ?? '…'} />
        <StatTile label={t('fees.tiles.expiring')} value={counts?.expiring ?? '…'} />
        <StatTile label={t('fees.tiles.overdue')} value={counts?.overdue ?? '…'} />
        <StatTile label={t('fees.tiles.neverPaid')} value={counts?.never_paid ?? '…'} />
        <StatTile
          label={t('fees.tiles.income', { year })}
          value={summary.data ? fmt.money(summary.data.total) : '…'}
          hint={summary.data ? t('fees.tiles.payments', { count: summary.data.months.reduce((s, m) => s + Number(m.payments), 0) }) : undefined}
        />
      </div>
      {summary.error && <Alert tone="error">{t('app.error', { message: summary.error.message })}</Alert>}
      {summary.data && summary.data.months.length > 0 && (
        <ChartCard title={t('fees.incomeChart', { year })}>
          <ColumnChart
            emptyLabel={t('reports.noData')}
            data={summary.data.months.map((m) => ({
              key: m.month,
              label: new Intl.DateTimeFormat(i18n.resolvedLanguage === 'ca-valencia' ? 'ca' : i18n.resolvedLanguage, {
                month: 'short',
              }).format(new Date(m.month)),
              value: Number(m.amount),
            }))}
          />
        </ChartCard>
      )}

      <Toolbar>
        <Input
          type="search"
          className="w-72"
          placeholder={t('members.search')}
          aria-label={t('members.search')}
          value={search}
          onChange={(e) => {
            setSearch(e.target.value)
            pager.resetPage()
          }}
        />
        <Select
          aria-label={t('fees.stateLabel')}
          value={filter}
          onChange={(e) => {
            setFilter(e.target.value as Filter)
            setSelected(new Set())
            pager.resetPage()
          }}
        >
          <option value="attention">
            {t('fees.filterAttention')}
            {attention !== undefined ? ` (${attention})` : ''}
          </option>
          {FEE_STATES.map((s) => (
            <option key={s} value={s}>
              {t(`fees.state.${s}`)}
              {counts ? ` (${counts[s]})` : ''}
            </option>
          ))}
          <option value="">{t('fees.filterAll')}</option>
        </Select>
        {canEdit && (
          <Button onClick={() => void sendReminders()} disabled={selected.size === 0 || sending}>
            {t('fees.sendReminders', { count: selected.size })}
          </Button>
        )}
      </Toolbar>

      {progress && (
        <Alert tone={progress.failed.length ? 'warning' : progress.captured ? 'info' : 'success'}>
          {sending
            ? t('fees.sendingProgress', { done: progress.done, total: progress.total })
            : t(progress.captured ? 'fees.remindersCaptured' : 'fees.remindersSent', {
                count: progress.total - progress.failed.length,
              })}
          {progress.failed.length > 0 && (
            <ul className="mt-1 list-disc pl-4">
              {progress.failed.map((f) => (
                <li key={f}>{f}</li>
              ))}
            </ul>
          )}
        </Alert>
      )}

      {rows.error && <Alert tone="error">{t('app.error', { message: rows.error.message })}</Alert>}
      {rows.isLoading && <p className="text-xs">{t('app.loading')}</p>}
      {rows.data && (
        <>
          {rows.data.rows.length === 0 ? (
            <p className="text-xs text-slate-600">{t('fees.empty')}</p>
          ) : (
            <Table
              columns={[
                ...(canEdit
                  ? [
                      <input
                        key="select"
                        type="checkbox"
                        aria-label={t('fees.selectPage')}
                        checked={allPageSelected}
                        disabled={pageSelectable.length === 0}
                        onChange={() =>
                          setSelected((prev) => {
                            const next = new Set(prev)
                            for (const r of pageSelectable) {
                              if (allPageSelected) next.delete(r.id)
                              else next.add(r.id)
                            }
                            return next
                          })
                        }
                      />,
                    ]
                  : []),
                <span key="number" title={t('members.number')}>
                  {t('members.numberShort')}
                </span>,
                <span key="name" className="inline-block min-w-48">
                  {t('members.name')}
                </span>,
                t('members.email'),
                t('fees.stateLabel'),
                t('fees.lastPayment'),
                t('fees.lastReminder'),
              ]}
            >
              {rows.data.rows.map((r) => (
                <tr key={r.id} className="cursor-pointer hover:bg-slate-50" onClick={() => navigate(`/members/${r.id}`)}>
                  {canEdit && (
                    <Td className="w-6">
                      <span onClick={(e) => e.stopPropagation()}>
                        <Checkbox
                          label=""
                          aria-label={t('fees.selectMember', { name: `${r.first_name} ${r.last_name}` })}
                          disabled={!selectable(r)}
                          title={!r.email ? t('fees.reminderNoEmail') : undefined}
                          checked={selected.has(r.id)}
                          onChange={() =>
                            setSelected((prev) => {
                              const next = new Set(prev)
                              if (next.has(r.id)) next.delete(r.id)
                              else next.add(r.id)
                              return next
                            })
                          }
                        />
                      </span>
                    </Td>
                  )}
                  <Td className="w-10 tabular-nums">{r.member_number}</Td>
                  <Td className="min-w-48 font-medium">
                    <Link to={`/members/${r.id}`} className="hover:underline" onClick={(e) => e.stopPropagation()}>
                      {r.first_name} {r.last_name}
                    </Link>
                  </Td>
                  <Td>{r.email ?? '—'}</Td>
                  <Td>
                    <FeeStateBadge overview={r} />
                  </Td>
                  <Td className="whitespace-nowrap tabular-nums">
                    {r.last_paid_on ? `${fmt.date(r.last_paid_on)} · ${fmt.money(r.last_amount)}` : '—'}
                  </Td>
                  <Td className="whitespace-nowrap">{fmt.dateTime(r.last_reminder_at)}</Td>
                </tr>
              ))}
            </Table>
          )}
          <Pagination
            page={pager.page}
            pageSize={pager.pageSize}
            total={rows.data.total}
            onPageChange={pager.setPage}
            onPageSizeChange={pager.setPageSize}
          />
        </>
      )}
    </section>
  )
}
