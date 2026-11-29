import { useState } from 'react'
import { useTranslation } from 'react-i18next'
import { Button, Select } from '@/components/ui'
import { brand } from './brand'

const STORAGE_KEY = 'kco.pageSize'
export const PAGE_SIZE_OPTIONS = brand.pagination?.pageSizeOptions ?? [10, 25, 50, 100]
const DEFAULT_PAGE_SIZE = brand.pagination?.defaultPageSize ?? 25

function readStoredPageSize() {
  const stored = Number(globalThis.localStorage?.getItem(STORAGE_KEY))
  return PAGE_SIZE_OPTIONS.includes(stored) ? stored : DEFAULT_PAGE_SIZE
}

/**
 * Page state for server-side paginated lists. The page size is a user preference shared by all lists
 * (stored in localStorage); the instance sets the default and the available options in brand.json.
 */
export function usePagination() {
  const [page, setPage] = useState(0)
  const [pageSize, setPageSizeState] = useState(readStoredPageSize)

  const setPageSize = (size: number) => {
    localStorage.setItem(STORAGE_KEY, String(size))
    setPageSizeState(size)
    setPage(0)
  }

  return {
    page,
    pageSize,
    setPage,
    setPageSize,
    resetPage: () => setPage(0),
    /** Inclusive [from, to] range for supabase-js `.range()`. */
    range: [page * pageSize, page * pageSize + pageSize - 1] as const,
  }
}

export function Pagination({
  page,
  pageSize,
  total,
  onPageChange,
  onPageSizeChange,
}: {
  page: number
  pageSize: number
  total: number
  onPageChange: (page: number) => void
  onPageSizeChange: (size: number) => void
}) {
  const { t } = useTranslation()
  const pages = Math.max(1, Math.ceil(total / pageSize))
  const from = total === 0 ? 0 : page * pageSize + 1
  const to = Math.min(total, (page + 1) * pageSize)

  return (
    <nav className="flex flex-wrap items-center justify-between gap-2 text-xs text-slate-600" aria-label={t('pagination.label')}>
      <span>{t('pagination.showing', { from, to, total })}</span>
      <div className="flex items-center gap-1.5">
        <label className="flex items-center gap-1">
          {t('pagination.perPage')}
          <Select value={pageSize} onChange={(e) => onPageSizeChange(Number(e.target.value))} className="py-0.5 text-xs">
            {PAGE_SIZE_OPTIONS.map((n) => (
              <option key={n} value={n}>
                {n}
              </option>
            ))}
          </Select>
        </label>
        <Button variant="secondary" disabled={page === 0} onClick={() => onPageChange(0)} aria-label={t('pagination.first')}>
          «
        </Button>
        <Button variant="secondary" disabled={page === 0} onClick={() => onPageChange(page - 1)}>
          {t('pagination.previous')}
        </Button>
        <span className="tabular-nums">{t('pagination.page', { page: page + 1, pages })}</span>
        <Button variant="secondary" disabled={page + 1 >= pages} onClick={() => onPageChange(page + 1)}>
          {t('pagination.next')}
        </Button>
        <Button variant="secondary" disabled={page + 1 >= pages} onClick={() => onPageChange(pages - 1)} aria-label={t('pagination.last')}>
          »
        </Button>
      </div>
    </nav>
  )
}
