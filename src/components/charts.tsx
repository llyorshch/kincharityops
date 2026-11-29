import type { ReactNode } from 'react'
import { useTranslation } from 'react-i18next'
import { Button } from './ui'

/*
 * Minimal, dependency-free charts for single-series counts.
 * - One series per chart, so no legend: the card title names it and every bar is direct-labelled.
 * - Each chart is also its table (label + value rows), readable without colour.
 * - Hover shows the exact value and share as a tooltip; bars have a larger hit area than the mark.
 */

export interface Datum {
  key: string
  label: string
  value: number
}

export function StatTile({ label, value, hint }: { label: string; value: ReactNode; hint?: string }) {
  return (
    <div className="flex flex-col gap-0.5 rounded-lg border border-slate-200 bg-white px-3 py-2">
      <span className="text-[11px] font-medium text-slate-500">{label}</span>
      <span className="text-xl font-semibold tabular-nums text-slate-900">{value}</span>
      {hint && <span className="text-[11px] text-slate-500">{hint}</span>}
    </div>
  )
}

export function ChartCard({
  title,
  onExport,
  children,
}: {
  title: string
  onExport?: () => void
  children: ReactNode
}) {
  const { t } = useTranslation()
  return (
    <section className="flex flex-col gap-2 rounded-lg border border-slate-200 bg-white p-3">
      <header className="flex items-center justify-between gap-2">
        <h3 className="text-sm font-semibold">{title}</h3>
        {onExport && (
          <Button variant="ghost" onClick={onExport} aria-label={`${t('reports.exportCsv')}: ${title}`}>
            ⤓ CSV
          </Button>
        )}
      </header>
      {children}
    </section>
  )
}

/** Horizontal bars, sorted by the caller. */
export function BarList({ data, emptyLabel }: { data: Datum[]; emptyLabel: string }) {
  const { t, i18n } = useTranslation()
  const total = data.reduce((s, d) => s + d.value, 0)
  const max = Math.max(1, ...data.map((d) => d.value))
  const pct = new Intl.NumberFormat(i18n.resolvedLanguage === 'ca-valencia' ? 'ca' : i18n.resolvedLanguage, {
    style: 'percent',
    maximumFractionDigits: 0,
  })

  if (data.length === 0 || total === 0) return <p className="text-xs text-slate-500">{emptyLabel}</p>

  return (
    <table className="w-full text-xs">
      <caption className="sr-only">{t('reports.tableCaption')}</caption>
      <tbody>
        {data.map((d) => (
          <tr key={d.key} className="group" title={`${d.label}: ${d.value} (${pct.format(d.value / total)})`}>
            <th scope="row" className="w-2/5 py-0.5 pr-2 text-left font-normal text-slate-700">
              <span className="line-clamp-1">{d.label}</span>
            </th>
            <td className="py-0.5">
              <div className="flex items-center gap-1.5">
                <div className="h-3 flex-1 rounded-r bg-slate-100/60">
                  <div
                    className="h-3 rounded-r bg-brand opacity-80 transition-opacity group-hover:opacity-100"
                    style={{ width: `${(d.value / max) * 100}%`, minWidth: d.value > 0 ? 2 : 0 }}
                  />
                </div>
                <span className="w-16 shrink-0 text-right tabular-nums text-slate-900">
                  {d.value}
                  <span className="ml-1 text-[10px] text-slate-500">{pct.format(d.value / total)}</span>
                </span>
              </div>
            </td>
          </tr>
        ))}
      </tbody>
    </table>
  )
}

/** Vertical bars for a time series (one bar per month). */
export function ColumnChart({ data, emptyLabel }: { data: Datum[]; emptyLabel: string }) {
  const { t } = useTranslation()
  const max = Math.max(1, ...data.map((d) => d.value))
  if (data.length === 0) return <p className="text-xs text-slate-500">{emptyLabel}</p>

  return (
    <div>
      <div className="flex h-32 items-end gap-0.5 border-b border-slate-200" role="img" aria-label={t('reports.tableCaption')}>
        {data.map((d) => (
          <div key={d.key} className="group flex h-full flex-1 flex-col items-center justify-end" title={`${d.label}: ${d.value}`}>
            <span className="text-[10px] tabular-nums text-slate-600 opacity-0 group-hover:opacity-100">{d.value}</span>
            <div
              className="w-full max-w-8 rounded-t bg-brand opacity-80 group-hover:opacity-100"
              style={{ height: `${(d.value / max) * 100}%`, minHeight: d.value > 0 ? 2 : 0 }}
            />
          </div>
        ))}
      </div>
      <div className="mt-0.5 flex gap-0.5">
        {data.map((d) => (
          <span key={d.key} className="flex-1 truncate text-center text-[10px] text-slate-500">
            {d.label}
          </span>
        ))}
      </div>
      <table className="sr-only">
        <tbody>
          {data.map((d) => (
            <tr key={d.key}>
              <th scope="row">{d.label}</th>
              <td>{d.value}</td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  )
}
