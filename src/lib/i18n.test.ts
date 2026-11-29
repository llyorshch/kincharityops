import { describe, expect, it, vi } from 'vitest'

vi.mock('@instance/brand.json', () => ({ default: { defaultLocale: 'en' } }))
vi.mock('@instance/logo.svg', () => ({ default: '/logo.svg' }))

const { normalizeLocale } = await import('./i18n')

describe('normalizeLocale', () => {
  it.each([
    ['ca', 'ca-valencia'],
    ['ca-ES', 'ca-valencia'],
    ['ca-ES-valencia', 'ca-valencia'],
    ['es-ES', 'es'],
    ['en-GB', 'en'],
    ['fr', undefined],
    [null, undefined],
  ])('%s -> %s', (input, expected) => {
    expect(normalizeLocale(input)).toBe(expected)
  })
})
