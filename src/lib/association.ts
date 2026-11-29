import { useQuery } from '@tanstack/react-query'
import { useEffect } from 'react'
import { applyBrandTheme, brand, brandLogoUrl, type ThemeColors } from './brand'
import { supabase } from './supabase'

export const BRANDING_BUCKET = 'branding'

/** Full association settings, only for approved users (bank details included). */
export interface AssociationSettings {
  short_name: string | null
  legal_name: string | null
  tax_id: string | null
  logo_path: string | null
  contact_email: string | null
  bank_details: string | null
  welcome_email_note: string | null
  default_locale: string
  membership_fee_amount: number
  membership_fee_months: number
  primary_color: string | null
  primary_foreground_color: string | null
  accent_color: string | null
  fee_reminder_days: number
  privacy_policy: Record<string, string>
  privacy_policy_version: string
  retention_contact_months: number | null
  retention_member_years: number | null
  allowed_email_domains: string[]
}

export const logoUrlFor = (path: string | null | undefined) =>
  path ? supabase.storage.from(BRANDING_BUCKET).getPublicUrl(path).data.publicUrl : brandLogoUrl

/**
 * Public identity of the association (works before signing in). Values edited by administrators in the
 * app take precedence over the build-time defaults from the instance's brand.json.
 */
export function useAssociation() {
  const query = useQuery({
    queryKey: ['association-public'],
    staleTime: 10 * 60 * 1000,
    queryFn: async () => {
      const { data, error } = await supabase
        .from('instance_settings')
        .select('short_name, legal_name, logo_path, primary_color, primary_foreground_color, accent_color')
        .maybeSingle()
      if (error) throw error
      return data
    },
  })
  const shortName = query.data?.short_name || brand.shortName
  const legalName = query.data?.legal_name || brand.name
  const logoUrl = logoUrlFor(query.data?.logo_path)
  const colors: ThemeColors = {
    primary: query.data?.primary_color || brand.colors.primary,
    primaryForeground: query.data?.primary_foreground_color || brand.colors.primaryForeground,
    accent: query.data?.accent_color || brand.colors.accent,
  }

  useEffect(() => {
    applyBrandTheme(colors)
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [colors.primary, colors.primaryForeground, colors.accent])

  useEffect(() => {
    document.title = shortName
    const icon = document.querySelector<HTMLLinkElement>('link[rel="icon"]')
    if (icon && query.data?.logo_path) icon.href = logoUrl
  }, [shortName, logoUrl, query.data?.logo_path])

  return { shortName, legalName, logoUrl, colors }
}

export function useAssociationSettings() {
  return useQuery({
    queryKey: ['association-settings'],
    queryFn: async () => {
      const { data, error } = await supabase.rpc('get_instance_settings').single()
      if (error) throw error
      return data as AssociationSettings
    },
  })
}
