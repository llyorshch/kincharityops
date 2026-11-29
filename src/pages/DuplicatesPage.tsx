import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { useState } from 'react'
import { useTranslation } from 'react-i18next'
import { Link } from 'react-router'
import { Alert, Badge, Button, Card, PageHeader } from '@/components/ui'
import { useAuth } from '@/lib/auth'
import { useRegions } from '@/lib/catalogs'
import { useFormatters } from '@/lib/format'
import { useDuplicateCandidates, type Candidate } from '@/lib/duplicates'
import { supabase } from '@/lib/supabase'
import { hasRole, MEMBER_STATUS_STYLES, type Member } from '@/lib/types'


type MemberSummary = Pick<
  Member,
  | 'id'
  | 'member_number'
  | 'first_name'
  | 'last_name'
  | 'email'
  | 'phone'
  | 'municipality'
  | 'region_id'
  | 'joined_on'
  | 'status'
  | 'issue_reason'
>

export function DuplicatesPage() {
  const { t } = useTranslation()
  const { profile } = useAuth()
  const canMerge = hasRole(profile?.role, 'restricted')
  const candidates = useDuplicateCandidates()
  const ids = [...new Set(candidates.data?.flatMap((c) => [c.member_a, c.member_b]) ?? [])]

  const members = useQuery({
    queryKey: ['duplicate-members', ids],
    enabled: ids.length > 0,
    queryFn: async () => {
      const { data, error } = await supabase
        .from('members')
        .select('id, member_number, first_name, last_name, email, phone, municipality, region_id, joined_on, status, issue_reason')
        .in('id', ids)
      if (error) throw error
      return new Map((data as MemberSummary[]).map((m) => [m.id, m]))
    },
  })

  return (
    <section className="flex flex-col gap-3">
      <PageHeader title={t('duplicates.title')} back={{ to: '/members', label: t('members.title') }} />
      <p className="text-xs text-slate-600">{t('duplicates.intro')}</p>
      {!canMerge && <Alert tone="info">{t('duplicates.mergeRestricted')}</Alert>}
      {candidates.error && <Alert tone="error">{t('app.error', { message: candidates.error.message })}</Alert>}
      {(candidates.isLoading || members.isLoading) && <p className="text-xs">{t('app.loading')}</p>}
      {candidates.data?.length === 0 && <Alert tone="success">{t('duplicates.none')}</Alert>}
      {members.data &&
        candidates.data?.map((c) => {
          const a = members.data.get(c.member_a)
          const b = members.data.get(c.member_b)
          if (!a || !b) return null
          return <CandidatePair key={`${c.member_a}-${c.member_b}`} candidate={c} a={a} b={b} canMerge={canMerge} />
        })}
    </section>
  )
}

function CandidatePair({
  candidate,
  a,
  b,
  canMerge,
}: {
  candidate: Candidate
  a: MemberSummary
  b: MemberSummary
  canMerge: boolean
}) {
  const { t } = useTranslation()
  const queryClient = useQueryClient()
  // Default: keep the oldest record (lowest membership number).
  const [keepId, setKeepId] = useState(a.member_number < b.member_number ? a.id : b.id)
  const [confirming, setConfirming] = useState(false)
  const keep = keepId === a.id ? a : b
  const remove = keepId === a.id ? b : a

  const refresh = () => {
    for (const key of [['duplicate-candidates'], ['members'], ['dashboard'], ['fees-overview']]) {
      void queryClient.invalidateQueries({ queryKey: key })
    }
  }

  const dismiss = useMutation({
    mutationFn: async () => {
      const { error } = await supabase
        .from('member_duplicate_dismissals')
        .insert({ member_a: candidate.member_a, member_b: candidate.member_b })
      if (error) throw error
      // A flagged pair is no longer an incident once reviewed.
      for (const m of [a, b]) {
        if (m.status === 'issue') {
          const { error: e2 } = await supabase
            .from('members')
            .update({ possible_duplicate_of: null })
            .eq('id', m.id)
            .eq('possible_duplicate_of', m.id === a.id ? b.id : a.id)
          if (e2) throw e2
        }
      }
    },
    onSuccess: refresh,
  })

  const merge = useMutation({
    mutationFn: async () => {
      const { error } = await supabase.rpc('merge_members', { p_keep: keep.id, p_remove: remove.id })
      if (error) throw error
    },
    onSuccess: refresh,
  })

  return (
    <Card>
      <div className="flex flex-col gap-2 text-xs">
        <div className="flex flex-wrap items-center gap-1.5">
          <span className="font-medium">{t('duplicates.matchedBy')}</span>
          {candidate.reasons.map((r) => (
            <Badge key={r} className="bg-amber-100 text-amber-900">
              {t(`duplicates.reason.${r}`)}
            </Badge>
          ))}
        </div>
        <div className="grid gap-2 md:grid-cols-2">
          {[a, b].map((m) => (
            <MemberColumn
              key={m.id}
              member={m}
              other={m.id === a.id ? b : a}
              selected={canMerge ? keepId === m.id : undefined}
              onSelect={() => {
                setKeepId(m.id)
                setConfirming(false)
              }}
            />
          ))}
        </div>
        {confirming && (
          <Alert tone="warning">
            {t('duplicates.mergeWarning', {
              keep: `${keep.member_number} ${keep.first_name} ${keep.last_name}`,
              remove: `${remove.member_number} ${remove.first_name} ${remove.last_name}`,
            })}
          </Alert>
        )}
        <div className="flex flex-wrap gap-1.5">
          {canMerge &&
            (confirming ? (
              <>
                <Button variant="danger" onClick={() => merge.mutate()} disabled={merge.isPending}>
                  {t('duplicates.confirmMerge')}
                </Button>
                <Button variant="secondary" onClick={() => setConfirming(false)}>
                  {t('app.cancel')}
                </Button>
              </>
            ) : (
              <Button onClick={() => setConfirming(true)}>
                {t('duplicates.merge', { number: keep.member_number })}
              </Button>
            ))}
          <Button variant="secondary" onClick={() => dismiss.mutate()} disabled={dismiss.isPending}>
            {t('duplicates.dismiss')}
          </Button>
        </div>
        {merge.error && <Alert tone="error">{t('app.error', { message: merge.error.message })}</Alert>}
        {dismiss.error && <Alert tone="error">{t('app.error', { message: dismiss.error.message })}</Alert>}
      </div>
    </Card>
  )
}

function MemberColumn({
  member: m,
  other,
  selected,
  onSelect,
}: {
  member: MemberSummary
  other: MemberSummary
  selected?: boolean
  onSelect: () => void
}) {
  const { t } = useTranslation()
  const fmt = useFormatters()
  const regions = useRegions()
  const region = (id: string | null) => fmt.localized(regions.data?.find((r) => r.id === id)?.name) || '—'
  const rows: [string, string, boolean][] = [
    [t('members.email'), m.email ?? '—', (m.email ?? '').toLowerCase() === (other.email ?? '').toLowerCase()],
    [t('members.phone'), m.phone ?? '—', !!m.phone && m.phone === other.phone],
    [t('members.municipality'), m.municipality ?? '—', false],
    [t('members.region'), region(m.region_id), false],
    [t('members.joinedOn'), fmt.date(m.joined_on), false],
  ]

  return (
    <div
      className={`flex flex-col gap-1 rounded-md border p-2 ${selected ? 'border-brand bg-slate-50' : 'border-slate-200'}`}
    >
      <div className="flex flex-wrap items-center gap-1.5">
        {selected !== undefined && (
          <input
            type="radio"
            name={`keep-${[m.id, other.id].sort().join('-')}`}
            aria-label={t('duplicates.keepThis')}
            checked={selected}
            onChange={onSelect}
          />
        )}
        <Link to={`/members/${m.id}`} target="_blank" className="font-semibold hover:underline">
          {m.member_number} · {m.first_name} {m.last_name}
        </Link>
        <Badge className={MEMBER_STATUS_STYLES[m.status]}>{t(`enums.memberStatus.${m.status}`)}</Badge>
        {selected && <span className="text-[11px] font-medium text-brand">{t('duplicates.keepThis')}</span>}
      </div>
      <dl className="grid grid-cols-[auto_1fr] gap-x-2 gap-y-0.5">
        {rows.map(([label, value, same]) => (
          <div key={label} className="contents">
            <dt className="text-slate-500">{label}</dt>
            <dd className={same && value !== '—' ? 'font-medium text-amber-900' : ''}>{value}</dd>
          </div>
        ))}
      </dl>
      {m.issue_reason && <p className="text-[11px] text-slate-500">{m.issue_reason}</p>}
    </div>
  )
}
