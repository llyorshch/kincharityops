import { describe, expect, it } from 'vitest'
import caValencia from './ca-valencia/common.json'
import en from './en/common.json'
import es from './es/common.json'

const keys = (obj: object, prefix = ''): string[] =>
  Object.entries(obj).flatMap(([k, v]) =>
    v && typeof v === 'object' ? keys(v as object, `${prefix}${k}.`) : [`${prefix}${k}`],
  )

describe('translations', () => {
  const reference = keys(en).sort()

  it.each([
    ['es', es],
    ['ca-valencia', caValencia],
  ])('%s has exactly the same keys as en', (_name, locale) => {
    expect(keys(locale).sort()).toEqual(reference)
  })

  it.each([
    ['en', en],
    ['es', es],
    ['ca-valencia', caValencia],
  ])('%s has no empty strings', (_name, locale) => {
    const flat = (obj: object): string[] => Object.values(obj).flatMap((v) => (typeof v === 'object' ? flat(v) : [v]))
    expect(flat(locale).filter((v) => !String(v).trim())).toEqual([])
  })
})
