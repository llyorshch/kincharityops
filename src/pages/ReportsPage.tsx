import { useMutation, useQuery } from '@tanstack/react-query'
import { useState } from 'react'
import { useTranslation } from 'react-i18next'
import { BarList, ChartCard, ColumnChart, StatTile, type Datum } from '@/components/charts'
import { Alert, Button, Input, PageHeader, Select, Toolbar } from '@/components/ui'
import { useAssociation } from '@/lib/association'
import { useAuth } from '@/lib/auth'
import { useRegions } from '@/lib/catalogs'
import { csvSeparatorFor, downloadCsv, toCsv } from '@/lib/csv'
import { intlLocale, useFormatters } from '@/lib/format'
import { supabase } from '@/lib/supabase'
import { hasRole, type Localized } from '@/lib/types'

interface Row {
  key: string | number | null
  count: number
  name?: Localized | null
  code?: string
  sensitive?: boolean
}

interface AssistanceReport {
  total: number
  families: number
  non_members: number
  linked: number
  unlinked: number
  by_month: Row[]
  by_tag: Row[]
  by_channel: Row[]
  by_sex: Row[]
  by_topic: Row[]
  by_referral: Row[]
  by_region: Row[]
}

interface MembersReport {
  members_at_end: number
  joined: number
  left: number
  family_members: number
  people: number
  by_status: Row[]
  joined_by_month: Row[]
  by_origin: Row[]
  by_region: Row[]
  by_special_zone: Row[]
  by_family_size: Row[]
  children_by_age: Row[]
}

interface ContactsReport {
  total: number
  converted: number
  by_channel: Row[]
  by_status: Row[]
}

type Preset = 'this_year' | 'last_year' | 'this_month' | 'last_12_months' | 'custom'
const AGE_BUCKETS = ['0-2', '3-5', '6-11', '12-17', '18+']
const iso = (d: Date) => `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`

function presetRange(preset: Exclude<Preset, 'custom'>): [string, string] {
  const now = new Date()
  const y = now.getFullYear()
  switch (preset) {
    case 'this_year':
      return [`${y}-01-01`, `${y}-12-31`]
    case 'last_year':
      return [`${y - 1}-01-01`, `${y - 1}-12-31`]
    case 'this_month':
      return [iso(new Date(y, now.getMonth(), 1)), iso(new Date(y, now.getMonth() + 1, 0))]
    case 'last_12_months':
      return [iso(new Date(y, now.getMonth() - 11, 1)), iso(now)]
  }
}

export function ReportsPage() {
  const { t, i18n } = useTranslation()
  const fmt = useFormatters()
  const { profile } = useAuth()
  const association = useAssociation()
  const regions = useRegions()
  const [preset, setPreset] = useState<Preset>('this_year')
  const [[from, to], setRange] = useState<[string, string]>(presetRange('this_year'))
  const [regionId, setRegionId] = useState('')
  const separator = csvSeparatorFor(i18n.resolvedLanguage)
  const canExportDetail = hasRole(profile?.role, 'restricted')

  const reports = useQuery({
    queryKey: ['reports', from, to, regionId],
    enabled: !!from && !!to && from <= to,
    queryFn: async () => {
      const region = regionId || null
      const [a, m, c] = await Promise.all([
        supabase.rpc('report_assistance', { p_from: from, p_to: to, p_region_id: region }),
        supabase.rpc('report_members', { p_from: from, p_to: to, p_region_id: region }),
        supabase.rpc('report_contacts', { p_from: from, p_to: to }),
      ])
      const error = a.error ?? m.error ?? c.error
      if (error) throw error
      return { assistance: a.data as AssistanceReport, members: m.data as MembersReport, contacts: c.data as ContactsReport }
    },
  })

  const monthLabel = (key: string) =>
    new Intl.DateTimeFormat(intlLocale(i18n.resolvedLanguage), { month: 'short', year: '2-digit' }).format(
      new Date(`${key}-01T00:00:00`),
    )
  const unknown = t('reports.unknown')

  /** Fills every month of the period so gaps show as empty bars. */
  function monthSeries(rows: Row[]): Datum[] {
    const counts = new Map(rows.map((r) => [String(r.key), r.count]))
    const out: Datum[] = []
    const start = new Date(`${from.slice(0, 7)}-01T00:00:00`)
    const end = new Date(`${to.slice(0, 7)}-01T00:00:00`)
    for (let d = start; d <= end && out.length < 60; d = new Date(d.getFullYear(), d.getMonth() + 1, 1)) {
      const key = `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}`
      out.push({ key, label: monthLabel(key), value: counts.get(key) ?? 0 })
    }
    return out
  }

  const enumSeries = (rows: Row[], prefix: string): Datum[] =>
    rows.map((r) => ({ key: String(r.key), label: r.key === 'unknown' ? unknown : t(`${prefix}.${r.key}`), value: r.count }))
  const namedSeries = (rows: Row[]): Datum[] =>
    rows.map((r) => ({ key: String(r.key), label: r.name ? fmt.localized(r.name) : unknown, value: r.count }))

  const a = reports.data?.assistance
  const m = reports.data?.members
  const c = reports.data?.contacts

  const charts = a && m && c
    ? {
        assistanceByMonth: { title: t('reports.assistanceByMonth'), data: monthSeries(a.by_month), time: true },
        byTag: {
          title: t('reports.byTag'),
          data: a.by_tag.map((r) => ({
            key: String(r.key),
            label: `${r.code} · ${fmt.localized(r.name)}${r.sensitive ? ' 🔒' : ''}`,
            value: r.count,
          })),
        },
        byChannel: { title: t('reports.byChannel'), data: enumSeries(a.by_channel, 'enums.channel') },
        byTopic: {
          title: t('reports.byTopic'),
          data: a.by_topic.map((r) => ({ key: String(r.key), label: t(`assistance.${camel(String(r.key))}`), value: r.count })),
        },
        bySex: { title: t('reports.bySex'), data: enumSeries(a.by_sex, 'enums.sex') },
        byReferral: { title: t('reports.byReferral'), data: namedSeries(a.by_referral) },
        assistanceByRegion: { title: t('reports.assistanceByRegion'), data: namedSeries(a.by_region) },
        joinedByMonth: { title: t('reports.joinedByMonth'), data: monthSeries(m.joined_by_month), time: true },
        membersByStatus: { title: t('reports.membersByStatus'), data: enumSeries(m.by_status, 'enums.memberStatus') },
        membersByRegion: { title: t('reports.membersByRegion'), data: namedSeries(m.by_region) },
        membersBySpecialZone: { title: t('reports.membersBySpecialZone'), data: namedSeries(m.by_special_zone) },
        membersByOrigin: { title: t('reports.membersByOrigin'), data: enumSeries(m.by_origin, 'enums.memberOrigin') },
        familySize: {
          title: t('reports.familySize'),
          data: m.by_family_size.map((r) => ({
            key: String(r.key),
            label: Number(r.key) >= 5 ? t('reports.peopleOrMore', { count: 5 }) : t('family.size', { count: Number(r.key) }),
            value: r.count,
          })),
        },
        childrenByAge: {
          title: t('reports.childrenByAge'),
          data: AGE_BUCKETS.map((b) => ({
            key: b,
            label: t('reports.ageBucket', { range: b }),
            value: m.children_by_age.find((r) => r.key === b)?.count ?? 0,
          })),
        },
        contactsByChannel: { title: t('reports.contactsByChannel'), data: enumSeries(c.by_channel, 'enums.channel') },
      }
    : null

  const fileBase = `${slug(association.shortName)}_${from}_${to}`

  function exportChart(name: string, title: string, data: Datum[]) {
    const csv = toCsv(
      data,
      [
        { header: title, value: (d) => d.label },
        { header: t('reports.count'), value: (d) => d.value },
      ],
      separator,
    )
    downloadCsv(`${fileBase}_${name}`, csv)
  }

  function exportSummary() {
    if (!charts || !a || !m || !c) return
    const rows: { section: string; item: string; value: number | string }[] = [
      { section: t('reports.period'), item: `${fmt.date(from)} – ${fmt.date(to)}`, value: '' },
      { section: t('reports.assistanceSection'), item: t('reports.totalAssistance'), value: a.total },
      { section: t('reports.assistanceSection'), item: t('reports.familiesAssisted'), value: a.families },
      { section: t('reports.assistanceSection'), item: t('reports.nonMembersAssisted'), value: a.non_members },
      { section: t('reports.membersSection'), item: t('reports.membersAtEnd'), value: m.members_at_end },
      { section: t('reports.membersSection'), item: t('reports.joined'), value: m.joined },
      { section: t('reports.membersSection'), item: t('reports.left'), value: m.left },
      { section: t('reports.membersSection'), item: t('reports.peopleInFamilies'), value: m.people },
      { section: t('reports.contactsSection'), item: t('reports.contactsReceived'), value: c.total },
      { section: t('reports.contactsSection'), item: t('reports.contactsConverted'), value: c.converted },
    ]
    for (const chart of Object.values(charts)) {
      for (const d of chart.data) rows.push({ section: chart.title, item: d.label, value: d.value })
    }
    const csv = toCsv(
      rows,
      [
        { header: t('reports.section'), value: (r) => r.section },
        { header: t('reports.item'), value: (r) => r.item },
        { header: t('reports.count'), value: (r) => r.value },
      ],
      separator,
    )
    downloadCsv(`${fileBase}_${t('reports.summaryFile')}`, csv)
  }

  return (
    <section className="flex flex-col gap-3">
      <PageHeader
        title={t('reports.title')}
        actions={
          <Button onClick={exportSummary} disabled={!charts}>
            ⤓ {t('reports.exportSummary')}
          </Button>
        }
      />
      <p className="text-xs text-slate-600">{t('reports.description')}</p>

      <Toolbar>
        <label className="flex flex-col gap-0.5 text-xs text-slate-600">
          {t('reports.period')}
          <Select
            value={preset}
            onChange={(e) => {
              const p = e.target.value as Preset
              setPreset(p)
              if (p !== 'custom') setRange(presetRange(p))
            }}
          >
            {(['this_year', 'last_year', 'this_month', 'last_12_months', 'custom'] as const).map((p) => (
              <option key={p} value={p}>
                {t(`reports.presets.${p}`)}
              </option>
            ))}
          </Select>
        </label>
        <label className="flex flex-col gap-0.5 text-xs text-slate-600">
          {t('filters.from')}
          <Input
            type="date"
            value={from}
            onChange={(e) => {
              setPreset('custom')
              setRange([e.target.value, to])
            }}
          />
        </label>
        <label className="flex flex-col gap-0.5 text-xs text-slate-600">
          {t('filters.to')}
          <Input
            type="date"
            value={to}
            onChange={(e) => {
              setPreset('custom')
              setRange([from, e.target.value])
            }}
          />
        </label>
        <label className="flex flex-col gap-0.5 text-xs text-slate-600">
          {t('members.region')}
          <Select value={regionId} onChange={(e) => setRegionId(e.target.value)}>
            <option value="">{t('filters.allRegions')}</option>
            {regions.data?.map((r) => (
              <option key={r.id} value={r.id}>
                {fmt.localized(r.name)}
              </option>
            ))}
          </Select>
        </label>
      </Toolbar>
      {from > to && <Alert tone="warning">{t('reports.invalidRange')}</Alert>}
      {reports.error && <Alert tone="error">{t('app.error', { message: reports.error.message })}</Alert>}
      {reports.isLoading && <p className="text-xs">{t('app.loading')}</p>}

      {charts && a && m && c && (
        <>
          <h2 className="mt-1 text-sm font-semibold text-slate-700">{t('reports.assistanceSection')}</h2>
          <div className="grid grid-cols-2 gap-2 md:grid-cols-4">
            <StatTile label={t('reports.totalAssistance')} value={a.total} />
            <StatTile label={t('reports.familiesAssisted')} value={a.families} hint={t('reports.familiesAssistedHint')} />
            <StatTile label={t('reports.nonMembersAssisted')} value={a.non_members} />
            <StatTile
              label={t('reports.linkedShare')}
              value={a.total ? `${Math.round((a.linked / a.total) * 100)} %` : '—'}
              hint={t('reports.linkedShareHint', { count: a.unlinked })}
            />
          </div>
          <div className="grid gap-2 lg:grid-cols-2">
            <ChartArea name="assistance_by_month" chart={charts.assistanceByMonth} onExport={exportChart} wide />
            <ChartArea name="by_tag" chart={charts.byTag} onExport={exportChart} />
            <ChartArea name="by_topic" chart={charts.byTopic} onExport={exportChart} />
            <ChartArea name="by_channel" chart={charts.byChannel} onExport={exportChart} />
            <ChartArea name="by_referral" chart={charts.byReferral} onExport={exportChart} />
            <ChartArea name="by_sex" chart={charts.bySex} onExport={exportChart} />
            <ChartArea name="assistance_by_region" chart={charts.assistanceByRegion} onExport={exportChart} />
          </div>

          <h2 className="mt-2 text-sm font-semibold text-slate-700">{t('reports.membersSection')}</h2>
          <div className="grid grid-cols-2 gap-2 md:grid-cols-4">
            <StatTile label={t('reports.membersAtEnd')} value={m.members_at_end} hint={t('reports.membersAtEndHint', { date: fmt.date(to) })} />
            <StatTile label={t('reports.joined')} value={m.joined} />
            <StatTile label={t('reports.left')} value={m.left} />
            <StatTile label={t('reports.peopleInFamilies')} value={m.people} hint={t('reports.peopleInFamiliesHint', { count: m.family_members })} />
          </div>
          <div className="grid gap-2 lg:grid-cols-2">
            <ChartArea name="joined_by_month" chart={charts.joinedByMonth} onExport={exportChart} wide />
            <ChartArea name="members_by_status" chart={charts.membersByStatus} onExport={exportChart} />
            <ChartArea name="members_by_region" chart={charts.membersByRegion} onExport={exportChart} />
            <ChartArea name="family_size" chart={charts.familySize} onExport={exportChart} />
            <ChartArea name="children_by_age" chart={charts.childrenByAge} onExport={exportChart} />
            <ChartArea name="members_by_origin" chart={charts.membersByOrigin} onExport={exportChart} />
            <ChartArea name="members_by_special_zone" chart={charts.membersBySpecialZone} onExport={exportChart} />
          </div>

          <h2 className="mt-2 text-sm font-semibold text-slate-700">{t('reports.contactsSection')}</h2>
          <div className="grid gap-2 lg:grid-cols-2">
            <div className="grid grid-cols-2 gap-2">
              <StatTile label={t('reports.contactsReceived')} value={c.total} />
              <StatTile
                label={t('reports.contactsConverted')}
                value={c.converted}
                hint={c.total ? t('reports.conversionRate', { rate: Math.round((c.converted / c.total) * 100) }) : undefined}
              />
            </div>
            <ChartArea name="contacts_by_channel" chart={charts.contactsByChannel} onExport={exportChart} />
          </div>

          <DetailExports from={from} to={to} regionId={regionId} canExport={canExportDetail} fileBase={fileBase} separator={separator} />
        </>
      )}
    </section>
  )
}

function ChartArea({
  name,
  chart,
  onExport,
  wide = false,
}: {
  name: string
  chart: { title: string; data: Datum[]; time?: boolean }
  onExport: (name: string, title: string, data: Datum[]) => void
  wide?: boolean
}) {
  const { t } = useTranslation()
  return (
    <div className={wide ? 'lg:col-span-2' : ''}>
      <ChartCard title={chart.title} onExport={() => onExport(name, chart.title, chart.data)}>
        {chart.time ? (
          <ColumnChart data={chart.data} emptyLabel={t('reports.noData')} />
        ) : (
          <BarList data={chart.data} emptyLabel={t('reports.noData')} />
        )}
      </ChartCard>
    </div>
  )
}

/** Record-level exports (personal data): only for users with restricted access. */
function DetailExports({
  from,
  to,
  regionId,
  canExport,
  fileBase,
  separator,
}: {
  from: string
  to: string
  regionId: string
  canExport: boolean
  fileBase: string
  separator: string
}) {
  const { t } = useTranslation()
  const fmt = useFormatters()

  const exportAssistance = useMutation({
    mutationFn: async () => {
      const rows = await fetchAll((offset) => {
        let q = supabase
          .from('assistance_records')
          .select(
            `occurred_on, person_name, sex, channels, info_membership, info_social_action, info_activities,
             title_information, title_processing,
             member:members${regionId ? '!inner' : ''}(member_number, first_name, last_name, municipality, region_id),
             assistance_record_tags(tags(code)), assistance_record_referrals(referral_bodies(name)),
             assistance_record_private(procedures)`,
          )
          .gte('occurred_on', from)
          .lte('occurred_on', to)
          .order('occurred_on')
        if (regionId) q = q.eq('member.region_id', regionId)
        return q.range(offset, offset + 999)
      })
      type R = {
        occurred_on: string
        person_name: string | null
        sex: string
        channels: string[]
        info_membership: boolean
        info_social_action: boolean
        info_activities: boolean
        title_information: boolean
        title_processing: boolean
        member: { member_number: number; first_name: string; last_name: string; municipality: string | null } | null
        assistance_record_tags: { tags: { code: string } }[]
        assistance_record_referrals: { referral_bodies: { name: Localized } }[]
        assistance_record_private: { procedures: string | null } | null
      }
      const yes = (v: boolean) => (v ? t('reports.yes') : '')
      const csv = toCsv(rows as R[], [
        { header: t('assistance.date'), value: (r) => r.occurred_on },
        { header: t('members.number'), value: (r) => r.member?.member_number },
        { header: t('assistance.person'), value: (r) => (r.member ? `${r.member.first_name} ${r.member.last_name}` : r.person_name) },
        { header: t('members.municipality'), value: (r) => r.member?.municipality },
        { header: t('assistance.sex'), value: (r) => t(`enums.sex.${r.sex}`) },
        { header: t('assistance.channels'), value: (r) => r.channels.map((c) => t(`enums.channel.${c}`)).join(', ') },
        { header: t('assistance.infoMembership'), value: (r) => yes(r.info_membership) },
        { header: t('assistance.infoSocialAction'), value: (r) => yes(r.info_social_action) },
        { header: t('assistance.infoActivities'), value: (r) => yes(r.info_activities) },
        { header: t('assistance.titleInformation'), value: (r) => yes(r.title_information) },
        { header: t('assistance.titleProcessing'), value: (r) => yes(r.title_processing) },
        { header: t('assistance.tags'), value: (r) => r.assistance_record_tags.map((x) => x.tags.code).join(', ') },
        {
          header: t('assistance.referrals'),
          value: (r) => r.assistance_record_referrals.map((x) => fmt.localized(x.referral_bodies.name)).join(', '),
        },
        { header: t('assistance.procedures'), value: (r) => r.assistance_record_private?.procedures },
      ], separator)
      downloadCsv(`${fileBase}_${t('reports.assistanceFile')}`, csv)
    },
  })

  const exportMembers = useMutation({
    mutationFn: async () => {
      const rows = await fetchAll((offset) => {
        let q = supabase
          .from('members')
          .select(
            `member_number, joined_on, first_name, last_name, email, phone, postal_code, municipality, status, origin,
             left_on, regions(name), family_members(birth_year), member_special_zones(special_zones(name))`,
          )
          .lte('joined_on', to)
          .order('member_number')
        if (regionId) q = q.eq('region_id', regionId)
        return q.range(offset, offset + 999)
      })
      type R = {
        member_number: number
        joined_on: string
        first_name: string
        last_name: string
        email: string | null
        phone: string | null
        postal_code: string | null
        municipality: string | null
        status: string
        origin: string | null
        left_on: string | null
        regions: { name: Localized } | null
        family_members: { birth_year: number }[]
        member_special_zones: { special_zones: { name: Localized } }[]
      }
      const csv = toCsv(rows as R[], [
        { header: t('members.number'), value: (r) => r.member_number },
        { header: t('members.firstName'), value: (r) => r.first_name },
        { header: t('members.lastName'), value: (r) => r.last_name },
        { header: t('members.joinedOn'), value: (r) => r.joined_on },
        { header: t('members.status'), value: (r) => t(`enums.memberStatus.${r.status}`) },
        { header: t('leave.title'), value: (r) => r.left_on },
        { header: t('members.email'), value: (r) => r.email },
        { header: t('members.phone'), value: (r) => r.phone },
        { header: t('members.postalCode'), value: (r) => r.postal_code },
        { header: t('members.municipality'), value: (r) => r.municipality },
        { header: t('members.region'), value: (r) => (r.regions ? fmt.localized(r.regions.name) : '') },
        {
          header: t('members.specialZones'),
          value: (r) => r.member_special_zones.map((z) => fmt.localized(z.special_zones.name)).join(', '),
        },
        { header: t('members.origin'), value: (r) => (r.origin ? t(`enums.memberOrigin.${r.origin}`) : '') },
        { header: t('reports.familySizeColumn'), value: (r) => 1 + r.family_members.length },
        { header: t('reports.childrenBirthYears'), value: (r) => r.family_members.map((f) => f.birth_year).sort().join(', ') },
      ], separator)
      downloadCsv(`${fileBase}_${t('reports.membersFile')}`, csv)
    },
  })

  const error = exportAssistance.error ?? exportMembers.error

  return (
    <section className="mt-2 flex flex-col gap-2 rounded-lg border border-slate-200 bg-white p-3">
      <h2 className="text-sm font-semibold">{t('reports.detailTitle')}</h2>
      <p className="text-xs text-slate-600">{t('reports.detailDescription')}</p>
      {canExport ? (
        <div className="flex flex-wrap gap-1.5">
          <Button variant="secondary" onClick={() => exportAssistance.mutate()} disabled={exportAssistance.isPending}>
            ⤓ {t('reports.exportAssistance')}
          </Button>
          <Button variant="secondary" onClick={() => exportMembers.mutate()} disabled={exportMembers.isPending}>
            ⤓ {t('reports.exportMembers')}
          </Button>
        </div>
      ) : (
        <Alert tone="info">{t('reports.detailRestricted')}</Alert>
      )}
      {error && <Alert tone="error">{t('app.error', { message: error.message })}</Alert>}
    </section>
  )
}

/** Fetches every page of a PostgREST query (1000 rows per request). */
async function fetchAll(page: (offset: number) => PromiseLike<{ data: unknown[] | null; error: { message: string } | null }>) {
  const out: unknown[] = []
  for (let offset = 0; ; offset += 1000) {
    const { data, error } = await page(offset)
    if (error) throw new Error(error.message)
    out.push(...(data ?? []))
    if (!data || data.length < 1000) return out
  }
}

const camel = (s: string) => s.replace(/_([a-z])/g, (_, c: string) => c.toUpperCase())
const slug = (s: string) =>
  s
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .replace(/[^a-zA-Z0-9]+/g, '-')
    .replace(/^-|-$/g, '')
    .toLowerCase()
