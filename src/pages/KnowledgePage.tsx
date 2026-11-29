import { keepPreviousData, useQuery } from '@tanstack/react-query'
import { useState } from 'react'
import { useTranslation } from 'react-i18next'
import { Link, useNavigate } from 'react-router'
import { Alert, Badge, ButtonLink, Input, PageHeader, Select, Table, Td, Toolbar } from '@/components/ui'
import { useRegions } from '@/lib/catalogs'
import { searchTerm, useFormatters } from '@/lib/format'
import { Pagination, usePagination } from '@/lib/pagination'
import { supabase } from '@/lib/supabase'
import { useDebounced } from '@/lib/useDebounced'
import { ORGANIZATION_TYPES, type Organization } from '@/lib/types'

type Row = Organization & { organization_contacts: { count: number }[] }

export function KnowledgePage() {
  const { t } = useTranslation()
  const fmt = useFormatters()
  const navigate = useNavigate()
  const regions = useRegions()
  const [search, setSearch] = useState('')
  const [type, setType] = useState('')
  const [regionId, setRegionId] = useState('')
  const pager = usePagination()
  const term = useDebounced(searchTerm(search))

  // Organizations matching by name, municipality, or by the name/position of one of their people.
  const orgs = useQuery({
    queryKey: ['organizations', term, type, regionId, pager.page, pager.pageSize],
    placeholderData: keepPreviousData,
    queryFn: async () => {
      let peopleOrgIds: string[] = []
      if (term) {
        const { data } = await supabase
          .from('organization_contacts')
          .select('organization_id')
          .or(`full_name.ilike.%${term}%,position.ilike.%${term}%`)
          .limit(200)
        peopleOrgIds = [...new Set((data ?? []).map((r) => r.organization_id as string))]
      }
      let q = supabase
        .from('organizations')
        .select('id, name, type, municipality, region_id, phones, emails, website, organization_contacts(count)', {
          count: 'exact',
        })
      if (term) {
        const filters = [`name.ilike.%${term}%`, `municipality.ilike.%${term}%`, `notes.ilike.%${term}%`]
        if (peopleOrgIds.length) filters.push(`id.in.(${peopleOrgIds.join(',')})`)
        q = q.or(filters.join(','))
      }
      if (type) q = q.eq('type', type)
      if (regionId) q = q.eq('region_id', regionId)
      const { data, error, count } = await q.order('name').range(...pager.range)
      if (error) throw error
      return { rows: data as unknown as Row[], total: count ?? 0 }
    },
  })

  return (
    <section className="flex flex-col gap-3">
      <PageHeader title={t('knowledge.title')} actions={<ButtonLink to="/knowledge/new">+ {t('knowledge.new')}</ButtonLink>} />
      <p className="text-xs text-slate-600">{t('knowledge.description')}</p>
      <Toolbar>
        <Input
          type="search"
          className="w-72"
          placeholder={t('knowledge.search')}
          aria-label={t('knowledge.search')}
          value={search}
          onChange={(e) => {
            setSearch(e.target.value)
            pager.resetPage()
          }}
        />
        <Select
          aria-label={t('knowledge.type')}
          value={type}
          onChange={(e) => {
            setType(e.target.value)
            pager.resetPage()
          }}
        >
          <option value="">{t('filters.allTypes')}</option>
          {ORGANIZATION_TYPES.map((o) => (
            <option key={o} value={o}>
              {t(`enums.organizationType.${o}`)}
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
      </Toolbar>

      {orgs.error && <Alert tone="error">{t('app.error', { message: orgs.error.message })}</Alert>}
      {orgs.isLoading && <p className="text-xs">{t('app.loading')}</p>}
      {orgs.data && (
        <>
          {orgs.data.rows.length === 0 ? (
            <p className="text-xs text-slate-600">{t('knowledge.empty')}</p>
          ) : (
            <Table
              columns={[
                t('knowledge.name'),
                t('knowledge.type'),
                t('members.municipality'),
                t('knowledge.phones'),
                t('knowledge.emails'),
                t('knowledge.people'),
              ]}
            >
              {orgs.data.rows.map((o) => (
                <tr key={o.id} className="cursor-pointer hover:bg-slate-50" onClick={() => navigate(`/knowledge/${o.id}`)}>
                  <Td className="font-medium">
                    <Link to={`/knowledge/${o.id}`} className="hover:underline" onClick={(e) => e.stopPropagation()}>
                      {o.name}
                    </Link>
                  </Td>
                  <Td>
                    <Badge>{t(`enums.organizationType.${o.type}`)}</Badge>
                  </Td>
                  <Td>{o.municipality ?? '—'}</Td>
                  <Td className="whitespace-nowrap">{o.phones.join(', ') || '—'}</Td>
                  <Td>
                    {o.emails.map((e) => (
                      <a key={e} href={`mailto:${e}`} className="mr-1 text-brand hover:underline" onClick={(ev) => ev.stopPropagation()}>
                        {e}
                      </a>
                    ))}
                  </Td>
                  <Td className="tabular-nums">{o.organization_contacts[0]?.count ?? 0}</Td>
                </tr>
              ))}
            </Table>
          )}
          <Pagination
            page={pager.page}
            pageSize={pager.pageSize}
            total={orgs.data.total}
            onPageChange={pager.setPage}
            onPageSizeChange={pager.setPageSize}
          />
        </>
      )}
    </section>
  )
}
