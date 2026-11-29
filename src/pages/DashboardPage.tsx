import { useQuery } from '@tanstack/react-query'
import { useTranslation } from 'react-i18next'
import { Link } from 'react-router'
import { useAuth } from '@/lib/auth'
import { useAssociation } from '@/lib/association'
import { supabase } from '@/lib/supabase'
import { hasRole } from '@/lib/types'

async function count(build: () => PromiseLike<{ count: number | null; error: unknown }>) {
  const { count, error } = await build()
  if (error) throw error
  return count ?? 0
}

function monthStart() {
  const d = new Date()
  return new Date(d.getFullYear(), d.getMonth(), 1).toISOString().slice(0, 10)
}

export function DashboardPage() {
  const { t } = useTranslation()
  const { profile } = useAuth()
  const association = useAssociation()

  const stats = useQuery({
    queryKey: ['dashboard'],
    queryFn: async () => {
      const head = { count: 'exact' as const, head: true }
      const fees = (state: string) => () => supabase.from('member_fee_overview').select('id', head).eq('fee_state', state)
      const [
        pendingContacts,
        activeMembers,
        pendingPayment,
        issues,
        recordsThisMonth,
        unlinkedRecords,
        organizations,
        feesOverdue,
        feesExpiring,
        feesNeverPaid,
      ] = await Promise.all([
          count(() => supabase.from('contacts').select('id', head).in('status', ['pending', 'contacted'])),
          count(() => supabase.from('members').select('id', head).in('status', ['active', 'exempt'])),
          count(() => supabase.from('members').select('id', head).eq('status', 'pending_payment')),
          count(() => supabase.from('members').select('id', head).eq('status', 'issue')),
          count(() => supabase.from('assistance_records').select('id', head).gte('occurred_on', monthStart())),
          count(() => supabase.from('assistance_records').select('id', head).is('member_id', null)),
          count(() => supabase.from('organizations').select('id', head)),
          count(fees('overdue')),
          count(fees('expiring')),
          count(fees('never_paid')),
        ])
      return {
        pendingContacts,
        activeMembers,
        pendingPayment,
        issues,
        recordsThisMonth,
        unlinkedRecords,
        organizations,
        feesOverdue,
        feesExpiring,
        feesNeverPaid,
      }
    },
  })
  const s = stats.data

  const sections = [
    {
      title: t('nav.contacts'),
      description: t('dashboard.contactsDescription'),
      to: '/contacts',
      stats: [{ label: t('dashboard.pendingContacts'), value: s?.pendingContacts, to: '/contacts?status=open' }],
      actions: [{ label: t('contacts.new'), to: '/contacts?new=1' }],
    },
    {
      title: t('nav.members'),
      description: t('dashboard.membersDescription'),
      to: '/members',
      stats: [
        { label: t('dashboard.activeMembers'), value: s?.activeMembers, to: '/members?status=active' },
        { label: t('enums.memberStatus.pending_payment'), value: s?.pendingPayment, to: '/members?status=pending_payment' },
        { label: t('enums.memberStatus.issue'), value: s?.issues, to: '/members?status=issue' },
      ],
      actions: [{ label: t('members.new'), to: '/members/new' }],
    },
    {
      title: t('nav.fees'),
      description: t('dashboard.feesDescription'),
      to: '/fees',
      stats: [
        { label: t('fees.state.overdue'), value: s?.feesOverdue, to: '/fees?state=overdue' },
        { label: t('fees.state.expiring'), value: s?.feesExpiring, to: '/fees?state=expiring' },
        { label: t('fees.state.never_paid'), value: s?.feesNeverPaid, to: '/fees?state=never_paid' },
      ],
      actions: [],
    },
    {
      title: t('nav.assistance'),
      description: t('dashboard.assistanceDescription'),
      to: '/assistance',
      stats: [
        { label: t('dashboard.recordsThisMonth'), value: s?.recordsThisMonth, to: '/assistance' },
        { label: t('dashboard.unlinkedRecords'), value: s?.unlinkedRecords, to: '/assistance?link=unlinked' },
      ],
      actions: [{ label: t('assistance.new'), to: '/assistance/new' }],
    },
    {
      title: t('nav.knowledge'),
      description: t('dashboard.knowledgeDescription'),
      to: '/knowledge',
      stats: [{ label: t('dashboard.organizations'), value: s?.organizations, to: '/knowledge' }],
      actions: [{ label: t('knowledge.new'), to: '/knowledge/new' }],
    },
  ]

  return (
    <section className="flex flex-col gap-4">
      <div>
        <h1 className="text-lg font-semibold">{t('dashboard.title', { name: profile?.full_name ?? profile?.email })}</h1>
        <p className="text-xs text-slate-600">{association.legalName}</p>
      </div>
      <div className="grid gap-3 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-5" data-tour="dashboard-actions">
        {sections.map((section) => (
          <article key={section.to} className="flex flex-col gap-3 rounded-lg border border-slate-200 bg-white p-3">
            <div>
              <Link to={section.to} className="text-sm font-semibold hover:underline">
                {section.title}
              </Link>
              <p className="text-xs text-slate-500">{section.description}</p>
            </div>
            <dl className="flex flex-col gap-1">
              {section.stats.map((stat) => (
                <Link key={stat.label} to={stat.to} className="flex items-baseline justify-between rounded px-1 hover:bg-slate-50">
                  <dt className="text-xs text-slate-600">{stat.label}</dt>
                  <dd className="text-base font-semibold tabular-nums">{stat.value ?? '…'}</dd>
                </Link>
              ))}
            </dl>
            <div className="mt-auto flex flex-wrap gap-1.5">
              {section.actions.map((a) => (
                <Link
                  key={a.to}
                  to={a.to}
                  className="rounded-md bg-brand px-2.5 py-1 text-xs font-medium text-brand-foreground hover:opacity-90"
                >
                  + {a.label}
                </Link>
              ))}
              <Link to={section.to} className="rounded-md border border-slate-300 px-2.5 py-1 text-xs hover:bg-slate-100">
                {t('dashboard.open')}
              </Link>
            </div>
          </article>
        ))}
      </div>
      <Link
        to="/reports"
        className="flex items-center justify-between rounded-lg border border-slate-200 bg-white px-3 py-2 hover:bg-slate-50"
      >
        <span>
          <span className="text-sm font-semibold">{t('nav.reports')}</span>
          <span className="ml-2 text-xs text-slate-500">{t('dashboard.reportsDescription')}</span>
        </span>
        <span className="text-xs text-brand">{t('dashboard.open')} →</span>
      </Link>
      {hasRole(profile?.role, 'admin') && (
        <p className="text-xs text-slate-500">
          <Link to="/users" className="text-brand hover:underline">
            {t('dashboard.manageUsers')}
          </Link>
          {' · '}
          <Link to="/settings" className="text-brand hover:underline">
            {t('dashboard.manageCatalogs')}
          </Link>
        </p>
      )}
    </section>
  )
}
