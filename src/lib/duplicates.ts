import { useQuery } from '@tanstack/react-query'
import { supabase } from './supabase'

/** A pair of members that may be the same family (public.member_duplicate_candidates). */
export interface Candidate {
  member_a: string
  member_b: string
  reasons: ('flagged' | 'document' | 'email' | 'phone' | 'name')[]
  score: number
}

export function useDuplicateCandidates() {
  return useQuery({
    queryKey: ['duplicate-candidates'],
    queryFn: async () => {
      const { data, error } = await supabase.rpc('member_duplicate_candidates')
      if (error) throw error
      return data as Candidate[]
    },
  })
}
