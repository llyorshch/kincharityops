import { describe, expect, it } from 'vitest'
import { csvSeparatorFor, toCsv } from './csv'

const columns = [
  { header: 'Name', value: (r: { name: string; n: number | null }) => r.name },
  { header: 'Count', value: (r: { name: string; n: number | null }) => r.n },
]

describe('toCsv', () => {
  it('quotes separators, quotes and newlines', () => {
    const csv = toCsv([{ name: 'a;b "c"\nd', n: 1 }], columns, ';')
    expect(csv).toBe('Name;Count\r\n"a;b ""c""\nd";1')
  })

  it('neutralises spreadsheet formulas but keeps negative numbers', () => {
    const csv = toCsv(
      [
        { name: '=HYPERLINK("x")', n: -3 },
        { name: '-5', n: null },
      ],
      columns,
      ',',
    )
    expect(csv.split('\r\n')[1]).toBe(`"'=HYPERLINK(""x"")",-3`)
    expect(csv.split('\r\n')[2]).toBe('-5,')
  })

  it('uses ; for Spanish and Valencian, , for English', () => {
    expect(csvSeparatorFor('es')).toBe(';')
    expect(csvSeparatorFor('ca-valencia')).toBe(';')
    expect(csvSeparatorFor('en')).toBe(',')
  })
})
