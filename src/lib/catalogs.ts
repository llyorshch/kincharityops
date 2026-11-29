import { useQuery } from '@tanstack/react-query'
import { supabase } from './supabase'
import type { ReferralBody, Region, SpecialZone, Tag } from './types'

const STALE = 5 * 60 * 1000

/*
 * Catalog hooks return every entry, including inactive ones, so that historical data can still be displayed.
 * Forms only offer active entries (plus the one currently selected) — see `selectable()`.
 */

export function selectable<T extends { id: string; is_active: boolean }>(items: T[] | undefined, selected: (string | null)[] = []) {
  return (items ?? []).filter((i) => i.is_active || selected.includes(i.id))
}

export function useRegions() {
  return useQuery({
    queryKey: ['catalog', 'regions'],
    staleTime: STALE,
    queryFn: async () => {
      const { data, error } = await supabase.from('regions').select('id, code, name, is_active').order('code')
      if (error) throw error
      return data as Region[]
    },
  })
}

export function useSpecialZones() {
  return useQuery({
    queryKey: ['catalog', 'special_zones'],
    staleTime: STALE,
    queryFn: async () => {
      const { data, error } = await supabase
        .from('special_zones')
        .select('id, code, name, description, is_active')
        .order('code')
      if (error) throw error
      return data as SpecialZone[]
    },
  })
}

/** All tags, including inactive ones (needed to display historical records). Forms filter by `is_active`. */
export function useTags() {
  return useQuery({
    queryKey: ['catalog', 'tags'],
    staleTime: STALE,
    queryFn: async () => {
      const { data, error } = await supabase
        .from('tags')
        .select('id, code, name, scope, description, color, is_sensitive, is_active, sort_order')
        .order('sort_order')
        .order('code')
      if (error) throw error
      return data as Tag[]
    },
  })
}

export function useReferralBodies() {
  return useQuery({
    queryKey: ['catalog', 'referral_bodies'],
    staleTime: STALE,
    queryFn: async () => {
      const { data, error } = await supabase.from('referral_bodies').select('id, name, organization_id, is_active')
      if (error) throw error
      return data as ReferralBody[]
    },
  })
}
