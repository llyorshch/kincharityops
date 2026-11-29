import { FunctionsHttpError } from '@supabase/supabase-js'
import { supabase } from './supabase'

export interface MemberEmailResult {
  /** Delivered to the SMTP server. */
  sent: boolean
  /** Not sent: stored for preview only (EMAIL_DELIVERY=capture, public demo). */
  captured: boolean
  recipient: string
  log_id: number | null
}

/** Outcome of sending the welcome e-mail as part of another action (creating a member). */
export type WelcomeOutcome = { status: 'sent' | 'captured' } | { status: 'failed'; message: string }

export async function trySendWelcomeEmail(memberId: string, locale: string): Promise<WelcomeOutcome> {
  try {
    const result = await sendWelcomeEmail(memberId, locale)
    return { status: result.captured ? 'captured' : 'sent' }
  } catch (err) {
    return { status: 'failed', message: (err as Error).message }
  }
}

async function sendMemberEmail(kind: 'welcome' | 'fee_reminder', memberId: string, locale: string) {
  const { data, error } = await supabase.functions.invoke('send-member-email', {
    body: { member_id: memberId, kind, locale },
  })
  if (error) {
    if (error instanceof FunctionsHttpError) {
      const body = await error.context.json().catch(() => null)
      throw new Error(body?.error ?? error.message)
    }
    throw error
  }
  return data as MemberEmailResult
}

/** Sends the welcome e-mail (membership number, fee and payment details). */
export const sendWelcomeEmail = (memberId: string, locale: string) => sendMemberEmail('welcome', memberId, locale)

/** Sends a fee renewal reminder. Accounting managers and administrators only. */
export const sendFeeReminder = (memberId: string, locale: string) => sendMemberEmail('fee_reminder', memberId, locale)
