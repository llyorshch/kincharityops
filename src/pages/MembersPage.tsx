import { keepPreviousData, useQuery } from '@tanstack/react-query'
import { useState } from 'react'
import { useTranslation } from 'react-i18next'
import { Link, useLocation, useNavigate, useSearchParams } from 'react-router'
import { Alert, Badge, ButtonLink, Input, PageHeader, Select, Table, Td, Toolbar } from '@/components/ui'
import { useRegions, useSpecialZones } from '@/lib/catalogs'
import { useDuplicateCandidates } from '@/lib/duplicates'
import { searchTerm, useFormatters } from '@/lib/format'
import { Pagination, usePagination } from '@/lib/pagination'
import { supabase } from '@/lib/supabase'
import { useDebounced } from '@/lib/useDebounced'
import { MEMBER_STATUSES, MEMBER_STATUS_STYLES, type Member } from '@/lib/types'

export function MembersPage() {
  const { t } = useTranslation()
  const fmt = useFormatters()
  const navigate = useNavigate()
  const [params] = useSearchParams()
  const [search, setSearch] = useState('')
  const [status, setStatus] = useState(params.get('status') ?? '')
  const [regionId, setRegionId] = useState('')
  const regions = useRegions()
  const specialZones = useSpecialZones()
  const [zoneId, setZoneId] = useState(params.get('zone') ?? '')
  const pager = usePagination()
  const term = useDebounced(searchTerm(search))
  const location = useLocation()
  const erased = (location.state as { erased?: boolean } | null)?.erased
  const duplicates = useDuplicateCandidates()

  const members = useQuery({
    queryKey: ['members', term, status, regionId, zoneId, pager.page, pager.pageSize],
    placeholderData: keepPreviousData,
    queryFn: async () => {
      let q = supabase
        .from('members')
        .select(
          `id, member_number, joined_on, first_name, last_name, email, phone, municipality, region_id, status,
           ${zoneId ? 'member_special_zones!inner(special_zone_id)' : 'member_special_zones(special_zone_id)'}`,
          { count: 'exact' },
        )
      if (term) {
        q = /^\d+$/.test(term)
          ? q.or(`member_number.eq.${term},phone.ilike.%${term}%`)
          : q.or(`first_name.ilike.%${term}%,last_name.ilike.%${term}%,email.ilike.%${term}%,municipality.ilike.%${term}%`)
      }
      if (status) q = q.eq('status', status)
      if (regionId) q = q.eq('region_id', regionId)
      if (zoneId) q = q.eq('member_special_zones.special_zone_id', zoneId)
      const { data, error, count } = await q.order('member_number', { ascending: false }).range(...pager.range)
      if (error) throw error
      return {
        rows: data as unknown as (Member & { member_special_zones: { special_zone_id: string }[] })[],
        total: count ?? 0,
      }
    },
  })

  const regionName = (id: string | null) => fmt.localized(regions.data?.find((r) => r.id === id)?.name) || '—'

  return (
    <section className="flex flex-col gap-3">
      <PageHeader
        title={t('members.title')}
        actions={
          <>
            <ButtonLink variant="secondary" to="/members/duplicates">
              {t('duplicates.title')}
              {duplicates.data ? ` (${duplicates.data.length})` : ''}
            </ButtonLink>
            <ButtonLink to="/members/new">+ {t('members.new')}</ButtonLink>
          </>
        }
      />
      {erased && <Alert tone="success">{t('gdpr.erased')}</Alert>}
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
          aria-label={t('members.status')}
          value={status}
          onChange={(e) => {
            setStatus(e.target.value)
            pager.resetPage()
          }}
        >
          <option value="">{t('filters.allStatuses')}</option>
          {MEMBER_STATUSES.map((s) => (
            <option key={s} value={s}>
              {t(`enums.memberStatus.${s}`)}
            </option>
          ))}
        </Select>
        <Select
          aria-label={t('members.region')}
          value={regionId}
          onChange={(e) => {
            setRegionId(e.target.value)
            pager.resetPage()
          }}
        >
          <option value="">{t('filters.allRegions')}</option>
          {regions.data?.map((r) => (
            <option key={r.id} value={r.id}>
              {fmt.localized(r.name)}
            </option>
          ))}
        </Select>
        {specialZones.data && specialZones.data.length > 0 && (
          <Select
            aria-label={t('members.specialZones')}
            value={zoneId}
            onChange={(e) => {
              setZoneId(e.target.value)
              pager.resetPage()
            }}
          >
            <option value="">{t('filters.allSpecialZones')}</option>
            {specialZones.data.map((z) => (
              <option key={z.id} value={z.id}>
                {fmt.localized(z.name)}
              </option>
            ))}
          </Select>
        )}
      </Toolbar>

      {members.error && <Alert tone="error">{t('app.error', { message: members.error.message })}</Alert>}
      {members.isLoading && <p className="text-xs">{t('app.loading')}</p>}
      {members.data && (
        <>
          {members.data.rows.length === 0 ? (
            <p className="text-xs text-slate-600">{t('members.empty')}</p>
          ) : (
            <Table
              columns={[
                <span title={t('members.number')}>{t('members.numberShort')}</span>,
                <span className="inline-block min-w-56">{t('members.name')}</span>,
                t('members.email'),
                t('members.phone'),
                t('members.municipality'),
                t('members.region'),
                t('members.joinedOn'),
                t('members.status'),
              ]}
            >
              {members.data.rows.map((m) => (
                <tr key={m.id} className="cursor-pointer hover:bg-slate-50" onClick={() => navigate(`/members/${m.id}`)}>
                  <Td className="w-10 tabular-nums">{m.member_number}</Td>
                  <Td className="min-w-56 font-medium">
                    <Link to={`/members/${m.id}`} className="hover:underline" onClick={(e) => e.stopPropagation()}>
                      {m.first_name} {m.last_name}
                    </Link>
                  </Td>
                  <Td>{m.email ?? '—'}</Td>
                  <Td className="whitespace-nowrap">{m.phone ?? '—'}</Td>
                  <Td>{m.municipality ?? '—'}</Td>
                  <Td>
                    {regionName(m.region_id)}
                    {m.member_special_zones.map((z) => (
                      <Badge key={z.special_zone_id} className="ml-1 bg-violet-100 text-violet-900">
                        {fmt.localized(specialZones.data?.find((s) => s.id === z.special_zone_id)?.name)}
                      </Badge>
                    ))}
                  </Td>
                  <Td>{fmt.date(m.joined_on)}</Td>
                  <Td>
                    <Badge className={MEMBER_STATUS_STYLES[m.status]}>{t(`enums.memberStatus.${m.status}`)}</Badge>
                  </Td>
                </tr>
              ))}
            </Table>
          )}
          <Pagination
            page={pager.page}
            pageSize={pager.pageSize}
            total={members.data.total}
            onPageChange={pager.setPage}
            onPageSizeChange={pager.setPageSize}
          />
        </>
      )}
    </section>
  )
}
