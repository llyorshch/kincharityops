export interface CsvColumn<T> {
  header: string
  value: (row: T) => string | number | boolean | null | undefined
}

/** Spreadsheet apps in es/ca locales expect ";" as separator; English ones expect ",". */
export const csvSeparatorFor = (locale: string | undefined) => (locale === 'en' ? ',' : ';')

function cell(value: unknown, separator: string) {
  if (value === null || value === undefined) return ''
  let text = String(value)
  // Prevent formula injection when the file is opened in a spreadsheet.
  if (/^[=+\-@\t\r]/.test(text) && !/^-?\d+([.,]\d+)?$/.test(text)) text = `'${text}`
  if (text.includes(separator) || /["\n\r]/.test(text)) text = `"${text.replaceAll('"', '""')}"`
  return text
}

export function toCsv<T>(rows: T[], columns: CsvColumn<T>[], separator = ',') {
  const lines = [columns.map((c) => cell(c.header, separator)).join(separator)]
  for (const row of rows) lines.push(columns.map((c) => cell(c.value(row), separator)).join(separator))
  return lines.join('\r\n')
}

/** Triggers a download. The BOM makes Excel open UTF-8 files with the right accents. */
export function downloadCsv(filename: string, csv: string) {
  const blob = new Blob(['﻿', csv], { type: 'text/csv;charset=utf-8' })
  const url = URL.createObjectURL(blob)
  const a = document.createElement('a')
  a.href = url
  a.download = filename.endsWith('.csv') ? filename : `${filename}.csv`
  document.body.appendChild(a)
  a.click()
  a.remove()
  URL.revokeObjectURL(url)
}
