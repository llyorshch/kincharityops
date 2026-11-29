import { describe, expect, it } from 'vitest'
import { contrastRatio, isHexColor, readableTextOn } from './color'

describe('colour helpers', () => {
  it('computes WCAG contrast ratios', () => {
    expect(contrastRatio('#000000', '#FFFFFF')).toBeCloseTo(21, 0)
    expect(contrastRatio('#FFFFFF', '#FFFFFF')).toBeCloseTo(1, 5)
    expect(contrastRatio('#0F766E', '#FFFFFF')).toBeGreaterThan(4.5)
  })

  it('picks a readable text colour', () => {
    expect(readableTextOn('#0F766E')).toBe('#FFFFFF')
    expect(readableTextOn('#FDE68A')).toBe('#111827')
  })

  it('validates hex colours', () => {
    expect(isHexColor('#a1B2c3')).toBe(true)
    expect(isHexColor('red')).toBe(false)
    expect(isHexColor('#abc')).toBe(false)
  })
})
