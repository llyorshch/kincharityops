import { describe, expect, it } from 'vitest'
import { addMonths } from './format'

describe('addMonths', () => {
  it('adds whole years', () => expect(addMonths('2026-03-10', 12)).toBe('2027-03-10'))
  it('crosses year boundaries', () => expect(addMonths('2026-11-29', 3)).toBe('2027-02-28'))
  it('clamps to the end of shorter months', () => expect(addMonths('2026-01-31', 1)).toBe('2026-02-28'))
  it('handles leap years', () => expect(addMonths('2028-02-29', 12)).toBe('2029-02-28'))
})
