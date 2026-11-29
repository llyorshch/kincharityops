import { useQuery } from '@tanstack/react-query'
import { supabase } from './supabase'

/** Public privacy notice (readable without signing in), edited under Settings → Privacy. */
export function usePrivacyPolicy() {
  return useQuery({
    queryKey: ['privacy-policy'],
    staleTime: 10 * 60 * 1000,
    queryFn: async () => {
      const { data, error } = await supabase
        .from('instance_settings')
        .select('privacy_policy, privacy_policy_version')
        .maybeSingle()
      if (error) throw error
      return data as { privacy_policy: Record<string, string>; privacy_policy_version: string } | null
    },
  })
}
