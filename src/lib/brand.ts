import brandJson from '@instance/brand.json'
import logoUrl from '@instance/logo.svg'

export type Locale = 'en' | 'es' | 'ca-valencia'

export interface Brand {
  name: string
  shortName: string
  colors: { primary: string; primaryForeground: string; accent: string }
  defaultLocale: Locale
  showPoweredBy: boolean
  privacyPolicyUrl?: string
  authProviders: { email: boolean; google: boolean; microsoft: boolean }
  pagination?: { defaultPageSize: number; pageSizeOptions: number[] }
}

export const brand = brandJson as Brand
export const brandLogoUrl: string = logoUrl

export type ThemeColors = Brand['colors']

/** Applies theme colors as CSS variables consumed by the Tailwind theme (defaults: the instance's brand.json). */
export function applyBrandTheme(colors: ThemeColors = brand.colors, target: HTMLElement = document.documentElement) {
  target.style.setProperty('--brand-primary', colors.primary)
  target.style.setProperty('--brand-primary-foreground', colors.primaryForeground)
  target.style.setProperty('--brand-accent', colors.accent)
}
