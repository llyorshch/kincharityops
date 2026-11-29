import { keepPreviousData, useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { useState } from 'react'
import { useTranslation } from 'react-i18next'
import { Link, useNavigate, useSearchParams } from 'react-router'
import { MemberPicker, memberLabel, type MemberOption } from '@/components/MemberPicker'
import { Alert, Badge, Button, ButtonLink, Input, PageHeader, Select, Table, Td, Toolbar } from '@/components/ui'
import { useTags } from '@/lib/catalogs'
import { searchTerm, useFormatters } from '@/lib/format'
import { Pagination, usePagination } from '@/lib/pagination'
import { supabase } from '@/lib/supabase'
import { useDebounced } from '@/lib/useDebounced'
import type { AssistanceRecord } from '@/lib/types'

type Row = AssistanceRecord & {
  member: MemberOption | null
  assistance_record_tags: { tag_id: string }[]
}

export function AssistancePage() {
  const { t } = useTranslation()
  const fmt = useFormatters()
  const navigate = useNavigate()
  const [params] = useSearchParams()
  const memberFilter = params.get('member')
  const [link, setLink] = useState(params.get('link') ?? '')
  const [tagId, setTagId] = useState('')
  const [from, setFrom] = useState('')
  const [to, setTo] = useState('')
  const [search, setSearch] = useState('')
  const [linking, setLinking] = useState<Row | null>(null)
  const tags = useTags()
  const pager = usePagination()
  const term = useDebounced(searchTerm(search))

  const records = useQuery({
    queryKey: ['assistance', memberFilter, link, tagId, from, to, term, pager.page, pager.pageSize],
    placeholderData: keepPreviousData,
    queryFn: async () => {
      const tagJoin = tagId ? 'assistance_record_tags!inner(tag_id)' : 'assistance_record_tags(tag_id)'
      let q = supabase
        .from('assistance_records')
        .select(
          `id, occurred_on, member_id, contact_id, person_name, sex, channels, info_membership, info_social_action,
           info_activities, title_information, title_processing,
           member:members(id, member_number, first_name, last_name), ${tagJoin}`,
          { count: 'exact' },
        )
      if (memberFilter) q = q.eq('member_id', memberFilter)
      if (link === 'linked') q = q.not('member_id', 'is', null)
      if (link === 'unlinked') q = q.is('member_id', null)
      if (tagId) q = q.eq('assistance_record_tags.tag_id', tagId)
      if (from) q = q.gte('occurred_on', from)
      if (to) q = q.lte('occurred_on', to)
      if (term) q = q.ilike('person_name', `%${term}%`)
      const { data, error, count } = await q
        .order('occurred_on', { ascending: false })
        .order('created_at', { ascending: false })
        .range(...pager.range)
      if (error) throw error
      return { rows: data as unknown as Row[], total: count ?? 0 }
    },
  })

  const tagById = (id: string) => tags.data?.find((tag) => tag.id === id)
  const reset = () => pager.resetPage()

  return (
    <section className="flex flex-col gap-3">
      <PageHeader
        title={t('assistance.title')}
        actions={
          <ButtonLink to={memberFilter ? `/assistance/new?member=${memberFilter}` : '/assistance/new'}>
            + {t('assistance.new')}
          </ButtonLink>
        }
      />
      {memberFilter && (
        <Alert tone="info">
          {t('assistance.filteredByMember')}{' '}
          <Link to="/assistance" className="font-medium underline">
            {t('filters.clear')}
          </Link>
        </Alert>
      )}
      <Toolbar>
        <Input
          type="search"
          className="w-56"
          placeholder={t('assistance.searchPerson')}
          aria-label={t('assistance.searchPerson')}
          value={search}
          onChange={(e) => {
            setSearch(e.target.value)
            reset()
          }}
        />
        {!memberFilter && (
          <Select
            aria-label={t('assistance.link')}
            value={link}
            onChange={(e) => {
              setLink(e.target.value)
              reset()
            }}
          >
            <option value="">{t('assistance.allRecords')}</option>
            <option value="linked">{t('assistance.linked')}</option>
            <option value="unlinked">{t('assistance.unlinked')}</option>
          </Select>
        )}
        <Select
          aria-label={t('assistance.tags')}
          value={tagId}
          onChange={(e) => {
            setTagId(e.target.value)
            reset()
          }}
        >
          <option value="">{t('filters.allTags')}</option>
          {tags.data?.map((tag) => (
            <option key={tag.id} value={tag.id}>
              {tag.code} · {fmt.localized(tag.name)}
            </option>
          ))}
        </Select>
        <label className="flex items-center gap-1 text-xs text-slate-600">
          {t('filters.from')}
          <Input
            type="date"
            value={from}
            onChange={(e) => {
              setFrom(e.target.value)
              reset()
            }}
          />
        </label>
        <label className="flex items-center gap-1 text-xs text-slate-600">
          {t('filters.to')}
          <Input
            type="date"
            value={to}
            onChange={(e) => {
              setTo(e.target.value)
              reset()
            }}
          />
        </label>
      </Toolbar>

      {linking && (
        <LinkMemberDialog
          record={linking}
          onClose={() => setLinking(null)}
        />
      )}

      {records.error && <Alert tone="error">{t('app.error', { message: records.error.message })}</Alert>}
      {records.isLoading && <p className="text-xs">{t('app.loading')}</p>}
      {records.data && (
        <>
          {records.data.rows.length === 0 ? (
            <p className="text-xs text-slate-600">{t('assistance.empty')}</p>
          ) : (
            <Table
              columns={[t('assistance.date'), t('assistance.person'), t('assistance.channels'), t('assistance.topics'), t('assistance.tags'), '']}
            >
              {records.data.rows.map((r) => (
                <tr key={r.id} className="cursor-pointer hover:bg-slate-50" onClick={() => navigate(`/assistance/${r.id}`)}>
                  <Td className="whitespace-nowrap">{fmt.date(r.occurred_on)}</Td>
                  <Td>
                    {r.member ? (
                      <Link
                        to={`/members/${r.member.id}`}
                        className="font-medium text-brand hover:underline"
                        onClick={(e) => e.stopPropagation()}
                      >
                        {memberLabel(r.member)}
                      </Link>
                    ) : (
                      <span>
                        {r.person_name ?? '—'} <Badge className="bg-amber-100 text-amber-900">{t('assistance.notLinked')}</Badge>
                      </span>
                    )}
                  </Td>
                  <Td>{r.channels.map((c) => t(`enums.channel.${c}`)).join(', ') || '—'}</Td>
                  <Td className="text-slate-600">{topicLabels(r, t).join(', ') || '—'}</Td>
                  <Td>
                    <div className="flex flex-wrap gap-1">
                      {r.assistance_record_tags.map(({ tag_id }) => {
                        const tag = tagById(tag_id)
                        return (
                          <span
                            key={tag_id}
                            title={fmt.localized(tag?.name)}
                            className="rounded px-1 text-[11px] font-medium"
                            style={{ backgroundColor: tag?.color ?? '#e2e8f0' }}
                          >
                            {tag?.code ?? '?'}
                          </span>
                        )
                      })}
                    </div>
                  </Td>
                  <Td className="text-right">
                    {!r.member && (
                      <Button
                        variant="secondary"
                        onClick={(e) => {
                          e.stopPropagation()
                          setLinking(r)
                        }}
                      >
                        {t('assistance.linkToMember')}
                      </Button>
                    )}
                  </Td>
                </tr>
              ))}
            </Table>
          )}
          <Pagination
            page={pager.page}
            pageSize={pager.pageSize}
            total={records.data.total}
            onPageChange={pager.setPage}
            onPageSizeChange={pager.setPageSize}
          />
        </>
      )}
    </section>
  )
}

export function topicLabels(r: AssistanceRecord, t: (key: string) => string) {
  return [
    r.info_membership && t('assistance.infoMembership'),
    r.info_social_action && t('assistance.infoSocialAction'),
    r.info_activities && t('assistance.infoActivities'),
    r.title_information && t('assistance.titleInformation'),
    r.title_processing && t('assistance.titleProcessing'),
  ].filter(Boolean) as string[]
}

/** Links an existing (unlinked) assistance record to a member, e.g. when the family joined afterwards. */
export function LinkMemberDialog({ record, onClose }: { record: { id: string; person_name: string | null }; onClose: () => void }) {
  const { t } = useTranslation()
  const queryClient = useQueryClient()
  const [member, setMember] = useState<MemberOption | null>(null)
  const mutation = useMutation({
    mutationFn: async () => {
      const { error } = await supabase.from('assistance_records').update({ member_id: member!.id }).eq('id', record.id)
      if (error) throw error
    },
    onSuccess: () => {
      void queryClient.invalidateQueries({ queryKey: ['assistance'] })
      void queryClient.invalidateQueries({ queryKey: ['assistance-record', record.id] })
      void queryClient.invalidateQueries({ queryKey: ['dashboard'] })
      onClose()
    },
  })
  return (
    <div className="flex flex-col gap-2 rounded-lg border border-brand bg-white p-3">
      <p className="text-sm font-semibold">{t('assistance.linkTitle', { name: record.person_name ?? '—' })}</p>
      <MemberPicker value={member} onChange={setMember} />
      {mutation.error && <Alert tone="error">{t('app.error', { message: mutation.error.message })}</Alert>}
      <div className="flex gap-1.5">
        <Button disabled={!member || mutation.isPending} onClick={() => mutation.mutate()}>
          {t('assistance.linkToMember')}
        </Button>
        <Button variant="secondary" onClick={onClose}>
          {t('app.cancel')}
        </Button>
      </div>
    </div>
  )
}
