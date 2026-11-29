// Sends an e-mail to a member.
//
// POST { member_id: string, kind?: 'welcome' | 'fee_reminder', locale?: 'en' | 'es' | 'ca-valencia' }
// with the caller's JWT.
//   welcome       membership number + fee + payment details. Any approved user (general and above).
//   fee_reminder  renewal reminder with the fee situation. Accounting managers and administrators only.
// The member is read with the caller's permissions (RLS); the association settings and the e-mail log
// use the service role.
//
// Delivery (secret EMAIL_DELIVERY):
//   smtp (default) — send through SMTP: SMTP_HOST, SMTP_PORT, SMTP_USER, SMTP_PASSWORD, SMTP_FROM, SMTP_SECURE.
//                    Hosted Supabase Edge Functions cannot connect to ports 25/587 — use port 465.
//   capture        — do not send anything; store the rendered message in email_log so the app can preview
//                    it. Used by the public demo, whose credentials are public and whose members have
//                    fictitious addresses.
import { createClient } from 'npm:@supabase/supabase-js@2'
import nodemailer from 'npm:nodemailer@6'
import { LOCALES, renderFeeReminderEmail, renderWelcomeEmail, type FeeReminderState, type Locale } from './templates.ts'

type Kind = 'welcome' | 'fee_reminder'

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
  'Access-Control-Allow-Methods': 'POST, OPTIONS',
}

const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), { status, headers: { ...corsHeaders, 'Content-Type': 'application/json' } })

const env = (name: string, fallback?: string) => {
  const value = Deno.env.get(name) ?? fallback
  if (value === undefined) throw new Error(`Missing environment variable ${name}`)
  return value
}

Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') return new Response('ok', { headers: corsHeaders })
  if (req.method !== 'POST') return json({ error: 'Method not allowed' }, 405)

  const authorization = req.headers.get('Authorization')
  if (!authorization) return json({ error: 'Not authenticated' }, 401)

  let body: { member_id?: string; kind?: string; locale?: string }
  try {
    body = await req.json()
  } catch {
    return json({ error: 'Invalid JSON body' }, 400)
  }
  if (!body.member_id) return json({ error: 'member_id is required' }, 400)
  const kind: Kind = body.kind === 'fee_reminder' ? 'fee_reminder' : 'welcome'
  if (body.kind !== undefined && body.kind !== kind) return json({ error: 'Unknown e-mail kind' }, 400)

  const supabaseUrl = env('SUPABASE_URL')
  const userClient = createClient(supabaseUrl, env('SUPABASE_ANON_KEY'), {
    global: { headers: { Authorization: authorization } },
    auth: { persistSession: false },
  })
  const admin = createClient(supabaseUrl, env('SUPABASE_SERVICE_ROLE_KEY'), { auth: { persistSession: false } })

  // Verify the JWT signature and expiry locally (no round trip to the Auth server).
  const token = authorization.replace(/^Bearer\s+/i, '')
  const { data: claimsData, error: claimsError } = await userClient.auth.getClaims(token)
  const userId = claimsData?.claims?.sub
  if (claimsError || !userId) return json({ error: 'Not authenticated' }, 401)
  const { data: allowed } =
    kind === 'fee_reminder'
      ? await userClient.rpc('can_manage_accounting')
      : await userClient.rpc('has_role', { minimum: 'general' })
  if (!allowed) return json({ error: 'Forbidden' }, 403)

  // Read the member with the caller's permissions.
  const { data: member, error: memberError } = await userClient
    .from('member_fee_overview')
    .select('id, member_number, first_name, last_name, email, fee_state, paid_until')
    .eq('id', body.member_id)
    .maybeSingle()
  if (memberError) return json({ error: memberError.message }, 400)
  if (!member) return json({ error: 'Member not found' }, 404)
  if (!member.email) return json({ error: 'The member has no e-mail address' }, 422)
  if (kind === 'fee_reminder' && !['expiring', 'overdue', 'never_paid'].includes(member.fee_state)) {
    return json({ error: 'The membership fee of this member does not need a reminder' }, 422)
  }

  const { data: settings, error: settingsError } = await admin.from('instance_settings').select('*').single()
  if (settingsError) return json({ error: settingsError.message }, 500)

  const locale: Locale = LOCALES.includes(body.locale as Locale)
    ? (body.locale as Locale)
    : (settings.default_locale as Locale)
  const intlLocale = locale === 'ca-valencia' ? 'ca-ES' : locale === 'es' ? 'es-ES' : 'en-GB'
  const associationName = settings.short_name || settings.legal_name || 'Kin Charity Ops'
  const memberFullName = `${member.first_name} ${member.last_name}`
  const common = {
    associationName,
    legalName: settings.legal_name || associationName,
    taxId: settings.tax_id,
    contactEmail: settings.contact_email,
    memberFirstName: member.first_name,
    memberNumber: member.member_number,
    feeAmount: new Intl.NumberFormat(intlLocale, { style: 'currency', currency: 'EUR' }).format(
      Number(settings.membership_fee_amount),
    ),
    feeMonths: settings.membership_fee_months,
    bankDetails: settings.bank_details?.trim() || null,
    paymentReference: `${member.member_number} ${memberFullName}`,
  }

  const email =
    kind === 'welcome'
      ? renderWelcomeEmail(locale, { ...common, memberFullName, note: settings.welcome_email_note?.trim() || null })
      : renderFeeReminderEmail(locale, {
          ...common,
          state: member.fee_state as FeeReminderState,
          paidUntil: member.paid_until
            ? new Intl.DateTimeFormat(intlLocale, { dateStyle: 'long', timeZone: 'UTC' }).format(new Date(member.paid_until))
            : null,
        })

  const log = (status: 'sent' | 'failed' | 'captured', error?: string) =>
    admin
      .from('email_log')
      .insert({
        kind,
        member_id: member.id,
        recipient: member.email,
        locale,
        status,
        error: error ?? null,
        sent_by: userId,
        subject: email.subject,
        body_text: status === 'captured' ? email.text : null,
        body_html: status === 'captured' ? email.html : null,
      })
      .select('id')
      .single()

  const markSent = async () => {
    if (kind !== 'welcome') return
    await userClient
      .from('members')
      .update({ welcome_email_sent_on: new Date().toISOString().slice(0, 10) })
      .eq('id', member.id)
  }

  if ((Deno.env.get('EMAIL_DELIVERY') ?? 'smtp') === 'capture') {
    const { data: entry, error: logError } = await log('captured')
    if (logError) return json({ error: logError.message }, 500)
    await markSent()
    return json({ sent: false, captured: true, recipient: member.email, locale, log_id: entry.id })
  }

  try {
    const port = Number(env('SMTP_PORT', '465'))
    const transporter = nodemailer.createTransport({
      host: env('SMTP_HOST'),
      port,
      secure: (Deno.env.get('SMTP_SECURE') ?? String(port === 465)) === 'true',
      auth: Deno.env.get('SMTP_USER') ? { user: env('SMTP_USER'), pass: env('SMTP_PASSWORD') } : undefined,
    })
    await transporter.sendMail({
      from: { name: associationName, address: env('SMTP_FROM') },
      replyTo: settings.contact_email || undefined,
      to: member.email,
      subject: email.subject,
      text: email.text,
      html: email.html,
    })
  } catch (err) {
    const message = err instanceof Error ? err.message : String(err)
    await log('failed', message)
    return json({ error: `E-mail could not be sent: ${message}` }, 502)
  }

  const { data: entry } = await log('sent')
  await markSent()
  return json({ sent: true, captured: false, recipient: member.email, locale, log_id: entry?.id ?? null })
})
