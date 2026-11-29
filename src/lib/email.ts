import { FunctionsHttpError } from '@supabase/supabase-js'
import { supabase } from './supabase'

/** Sends the welcome e-mail (membership number, fee and payment details) through the Edge Function. */
export async function sendWelcomeEmail(memberId: string, locale: string) {
  const { data, error } = await supabase.functions.invoke('send-welcome-email', {
    body: { member_id: memberId, locale },
  })
  if (error) {
    if (error instanceof FunctionsHttpError) {
      const body = await error.context.json().catch(() => null)
      throw new Error(body?.error ?? error.message)
    }
    throw error
  }
  return data as { sent: boolean; recipient: string }
}
