import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { useState, type FormEvent } from 'react'
import { useTranslation } from 'react-i18next'
import { EmailHistory } from '@/components/EmailPreviewDialog'
import { LocaleSelect } from '@/components/LocaleSelect'
import { Alert, Badge, Button, Card, Checkbox, Field, Input, Select, Table, Td } from '@/components/ui'
import { useAssociationSettings } from '@/lib/association'
import { useAuth } from '@/lib/auth'
import { sendFeeReminder } from '@/lib/email'
import { addMonths, daysUntil, today, useFormatters } from '@/lib/format'
import { RECEIPTS_BUCKET, useMemberFeeOverview, useReceiptUploadsEnabled } from '@/lib/fees'
import { supabase } from '@/lib/supabase'
import {
  canManageAccounting,
  FEE_STATE_STYLES,
  hasRole,
  PAYMENT_METHODS,
  REMINDABLE_FEE_STATES,
  type MemberFeeOverview,
  type MembershipFee,
  type PaymentMethod,
} from '@/lib/types'

const RECEIPT_TYPES = 'application/pdf,image/png,image/jpeg,image/webp'
const MAX_RECEIPT_BYTES = 5 * 1024 * 1024

export function FeeStateBadge({ overview }: { overview: Pick<MemberFeeOverview, 'fee_state' | 'paid_until'> }) {
  const { t } = useTranslation()
  const fmt = useFormatters()
  const label =
    overview.fee_state === 'current' || overview.fee_state === 'expiring'
      ? t('fees.paidUntil', { date: fmt.date(overview.paid_until) })
      : overview.fee_state === 'overdue'
        ? t('fees.expiredOn', { date: fmt.date(overview.paid_until) })
        : t(`fees.state.${overview.fee_state}`)
  return <Badge className={FEE_STATE_STYLES[overview.fee_state]}>{label}</Badge>
}

export function FeesCard({ memberId, memberEmail }: { memberId: string; memberEmail: string | null }) {
  const { t } = useTranslation()
  const fmt = useFormatters()
  const queryClient = useQueryClient()
  const { profile } = useAuth()
  const canEdit = canManageAccounting(profile)
  const canOpenReceipts = canEdit || hasRole(profile?.role, 'restricted')
  const overview = useMemberFeeOverview(memberId)
  const [adding, setAdding] = useState(false)
  const [confirmDelete, setConfirmDelete] = useState<string | null>(null)

  const fees = useQuery({
    queryKey: ['fees', memberId],
    queryFn: async () => {
      const { data, error } = await supabase
        .from('membership_fees')
        .select('id, member_id, paid_on, amount, payment_method, period_start, period_end, receipt_path, validated_by, notes')
        .eq('member_id', memberId)
        .order('period_start', { ascending: false })
      if (error) throw error
      return data as MembershipFee[]
    },
  })

  const refresh = () => {
    for (const key of [['fees', memberId], ['fee-overview', memberId], ['member', memberId], ['fees-overview'], ['dashboard']]) {
      void queryClient.invalidateQueries({ queryKey: key })
    }
  }

  const remove = useMutation({
    mutationFn: async (fee: MembershipFee) => {
      const { error } = await supabase.from('membership_fees').delete().eq('id', fee.id)
      if (error) throw error
      if (fee.receipt_path) await supabase.storage.from(RECEIPTS_BUCKET).remove([fee.receipt_path])
    },
    onSuccess: () => {
      setConfirmDelete(null)
      refresh()
    },
  })

  const openReceipt = useMutation({
    mutationFn: async (path: string) => {
      const { data, error } = await supabase.storage.from(RECEIPTS_BUCKET).createSignedUrl(path, 60)
      if (error) throw error
      window.open(data.signedUrl, '_blank', 'noopener')
    },
  })

  const o = overview.data
  const remindable = o && REMINDABLE_FEE_STATES.includes(o.fee_state)

  return (
    <Card
      title={t('fees.title')}
      className="md:col-span-2"
      actions={
        canEdit &&
        !adding && (
          <Button variant="secondary" onClick={() => setAdding(true)}>
            + {t('fees.recordPayment')}
          </Button>
        )
      }
    >
      <div className="flex flex-col gap-2 text-xs">
        {o && (
          <div className="flex flex-wrap items-center gap-2">
            <FeeStateBadge overview={o} />
            {o.fee_state === 'expiring' && o.paid_until && (
              <span className="text-slate-600">{t('fees.daysLeft', { count: daysUntil(o.paid_until) })}</span>
            )}
          </div>
        )}
        {!canEdit && <p className="text-[11px] text-slate-500">{t('fees.readOnlyHint')}</p>}

        {adding && o && (
          <PaymentForm
            memberId={memberId}
            paidUntil={o.paid_until}
            onDone={() => {
              setAdding(false)
              refresh()
            }}
            onCancel={() => setAdding(false)}
          />
        )}

        {fees.error && <Alert tone="error">{t('app.error', { message: fees.error.message })}</Alert>}
        {fees.data && fees.data.length === 0 && <p className="text-slate-500">{t('fees.noPayments')}</p>}
        {fees.data && fees.data.length > 0 && (
          <Table
            columns={[
              t('fees.paidOn'),
              t('fees.amount'),
              t('fees.method'),
              t('fees.period'),
              t('fees.receipt'),
              ...(canEdit ? [''] : []),
            ]}
          >
            {fees.data.map((f) => (
              <tr key={f.id}>
                <Td className="whitespace-nowrap">{fmt.date(f.paid_on)}</Td>
                <Td className="tabular-nums">{fmt.money(f.amount)}</Td>
                <Td>
                  {t(`enums.paymentMethod.${f.payment_method}`)}
                  {f.notes && <span className="block text-[11px] text-slate-500">{f.notes}</span>}
                </Td>
                <Td className="whitespace-nowrap">
                  {fmt.date(f.period_start)} – {fmt.date(f.period_end)}
                </Td>
                <Td>
                  {f.receipt_path ? (
                    canOpenReceipts ? (
                      <Button variant="ghost" onClick={() => openReceipt.mutate(f.receipt_path!)}>
                        {t('fees.openReceipt')}
                      </Button>
                    ) : (
                      <span title={t('fees.receiptRestricted')}>{t('fees.attached')}</span>
                    )
                  ) : (
                    '—'
                  )}
                  {f.validated_by && <Badge className="ml-1 bg-emerald-50 text-emerald-800">{t('fees.validated')}</Badge>}
                </Td>
                {canEdit && (
                  <Td className="whitespace-nowrap text-right">
                    {confirmDelete === f.id ? (
                      <>
                        <Button variant="danger" onClick={() => remove.mutate(f)} disabled={remove.isPending}>
                          {t('common.confirmDelete')}
                        </Button>{' '}
                        <Button variant="ghost" onClick={() => setConfirmDelete(null)}>
                          {t('app.cancel')}
                        </Button>
                      </>
                    ) : (
                      <Button variant="ghost" onClick={() => setConfirmDelete(f.id)} aria-label={t('common.delete')}>
                        ✕
                      </Button>
                    )}
                  </Td>
                )}
              </tr>
            ))}
          </Table>
        )}
        {remove.error && <Alert tone="error">{t('app.error', { message: remove.error.message })}</Alert>}
        {openReceipt.error && <Alert tone="error">{t('app.error', { message: openReceipt.error.message })}</Alert>}

        {canEdit && remindable && <ReminderSection memberId={memberId} memberEmail={memberEmail} />}
      </div>
    </Card>
  )
}

function PaymentForm({
  memberId,
  paidUntil,
  onDone,
  onCancel,
}: {
  memberId: string
  paidUntil: string | null
  onDone: () => void
  onCancel: () => void
}) {
  const { t } = useTranslation()
  const { session } = useAuth()
  const settings = useAssociationSettings()
  const uploadsEnabled = useReceiptUploadsEnabled().data === true
  const months = settings.data?.membership_fee_months ?? 12
  // A renewal paid before the current period ends starts when that period ends; otherwise it starts today.
  const defaultStart = paidUntil && paidUntil >= today() ? paidUntil : today()
  const [paidOn, setPaidOn] = useState(today())
  const [amount, setAmount] = useState<string | null>(null)
  const [method, setMethod] = useState<PaymentMethod>('bank_transfer')
  const [periodStart, setPeriodStart] = useState(defaultStart)
  const [periodEnd, setPeriodEnd] = useState<string | null>(null)
  const [validated, setValidated] = useState(true)
  const [notes, setNotes] = useState('')
  const [receipt, setReceipt] = useState<File | null>(null)
  const [fileError, setFileError] = useState('')
  const amountValue = amount ?? String(settings.data?.membership_fee_amount ?? '')
  const periodEndValue = periodEnd ?? addMonths(periodStart, months)

  const save = useMutation({
    mutationFn: async () => {
      let receiptPath: string | null = null
      if (receipt) {
        const ext = receipt.name.split('.').pop()?.toLowerCase() || 'bin'
        receiptPath = `${memberId}/${crypto.randomUUID()}.${ext}`
        const { error } = await supabase.storage
          .from(RECEIPTS_BUCKET)
          .upload(receiptPath, receipt, { contentType: receipt.type, upsert: false })
        if (error) throw error
      }
      const { error } = await supabase.from('membership_fees').insert({
        member_id: memberId,
        paid_on: paidOn,
        amount: Number(amountValue),
        payment_method: method,
        period_start: periodStart,
        period_end: periodEndValue,
        receipt_path: receiptPath,
        validated_by: validated ? session?.user.id : null,
        notes: notes.trim() || null,
      })
      if (error) {
        if (receiptPath) await supabase.storage.from(RECEIPTS_BUCKET).remove([receiptPath])
        throw error
      }
    },
    onSuccess: onDone,
  })

  function submit(e: FormEvent) {
    e.preventDefault()
    save.mutate()
  }

  return (
    <form onSubmit={submit} className="grid gap-2 rounded-md border border-slate-200 bg-slate-50 p-2 sm:grid-cols-4">
      <Field label={t('fees.paidOn')}>
        <Input type="date" required value={paidOn} max={today()} onChange={(e) => setPaidOn(e.target.value)} />
      </Field>
      <Field label={t('fees.amount')}>
        <Input
          type="number"
          required
          min="0"
          step="0.01"
          value={amountValue}
          onChange={(e) => setAmount(e.target.value)}
        />
      </Field>
      <Field label={t('fees.method')}>
        <Select value={method} onChange={(e) => setMethod(e.target.value as PaymentMethod)}>
          {PAYMENT_METHODS.map((m) => (
            <option key={m} value={m}>
              {t(`enums.paymentMethod.${m}`)}
            </option>
          ))}
        </Select>
      </Field>
      <div />
      <Field label={t('fees.periodStart')}>
        <Input
          type="date"
          required
          value={periodStart}
          onChange={(e) => {
            setPeriodStart(e.target.value)
            setPeriodEnd(null)
          }}
        />
      </Field>
      <Field label={t('fees.periodEnd')} hint={t('fees.periodHint', { count: months })}>
        <Input
          type="date"
          required
          min={periodStart}
          value={periodEndValue}
          onChange={(e) => setPeriodEnd(e.target.value)}
        />
      </Field>
      <Field
        label={t('fees.receipt')}
        hint={uploadsEnabled ? t('fees.receiptHint') : t('fees.receiptUploadsDisabled')}
        className="sm:col-span-2"
      >
        <Input
          disabled={!uploadsEnabled}
          type="file"
          accept={RECEIPT_TYPES}
          onChange={(e) => {
            const file = e.target.files?.[0] ?? null
            if (file && file.size > MAX_RECEIPT_BYTES) {
              setFileError(t('fees.receiptTooLarge'))
              setReceipt(null)
              e.target.value = ''
              return
            }
            setFileError('')
            setReceipt(file)
          }}
        />
      </Field>
      <Field label={t('fees.notes')} className="sm:col-span-3">
        <Input value={notes} onChange={(e) => setNotes(e.target.value)} />
      </Field>
      <div className="flex items-end">
        <Checkbox label={t('fees.markValidated')} checked={validated} onChange={(e) => setValidated(e.target.checked)} />
      </div>
      {fileError && (
        <div className="sm:col-span-4">
          <Alert tone="warning">{fileError}</Alert>
        </div>
      )}
      {save.error && (
        <div className="sm:col-span-4">
          <Alert tone="error">{t('app.error', { message: save.error.message })}</Alert>
        </div>
      )}
      <div className="flex gap-1.5 sm:col-span-4">
        <Button type="submit" disabled={save.isPending || periodEndValue <= periodStart}>
          {save.isPending ? t('app.loading') : t('fees.savePayment')}
        </Button>
        <Button variant="secondary" onClick={onCancel}>
          {t('app.cancel')}
        </Button>
      </div>
    </form>
  )
}

function ReminderSection({ memberId, memberEmail }: { memberId: string; memberEmail: string | null }) {
  const { t, i18n } = useTranslation()
  const queryClient = useQueryClient()
  const [locale, setLocale] = useState(i18n.resolvedLanguage ?? 'en')
  const [previewId, setPreviewId] = useState<number | null>(null)
  const send = useMutation({
    mutationFn: () => sendFeeReminder(memberId, locale),
    onSuccess: (result) => {
      if (result.captured && result.log_id) setPreviewId(result.log_id)
    },
    onSettled: () => {
      void queryClient.invalidateQueries({ queryKey: ['email-log', memberId] })
      void queryClient.invalidateQueries({ queryKey: ['fee-overview', memberId] })
      void queryClient.invalidateQueries({ queryKey: ['fees-overview'] })
    },
  })

  return (
    <div className="flex flex-col gap-2 border-t border-slate-100 pt-2">
      <h3 className="text-xs font-semibold">{t('fees.reminderTitle')}</h3>
      {!memberEmail ? (
        <Alert tone="warning">{t('fees.reminderNoEmail')}</Alert>
      ) : (
        <div className="flex flex-wrap items-end gap-1.5">
          <LocaleSelect value={locale} onChange={setLocale} />
          <Button variant="secondary" onClick={() => send.mutate()} disabled={send.isPending}>
            {send.isPending ? t('app.loading') : t('fees.sendReminder')}
          </Button>
        </div>
      )}
      {send.isSuccess &&
        (send.data.captured ? (
          <Alert tone="info">{t('email.captured', { email: send.data.recipient })}</Alert>
        ) : (
          <Alert tone="success">{t('email.sent', { email: send.data.recipient })}</Alert>
        ))}
      {send.error && <Alert tone="error">{t('app.error', { message: send.error.message })}</Alert>}
      <EmailHistory memberId={memberId} kind="fee_reminder" previewId={previewId} onPreview={setPreviewId} />
    </div>
  )
}
