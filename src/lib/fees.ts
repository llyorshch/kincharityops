import { useQuery } from '@tanstack/react-query'
import { supabase } from './supabase'
import type { MemberFeeOverview } from './types'

/** Private storage bucket for payment receipts. */
export const RECEIPTS_BUCKET = 'receipts'

/** Fee situation of one member, as computed by the member_fee_overview view. */
export function useMemberFeeOverview(memberId: string) {
  return useQuery({
    queryKey: ['fee-overview', memberId],
    queryFn: async () => {
      const { data, error } = await supabase.from('member_fee_overview').select('*').eq('id', memberId).single()
      if (error) throw error
      return data as MemberFeeOverview
    },
  })
}
