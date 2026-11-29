import { useMutation, useQueryClient } from '@tanstack/react-query'
import { useState, type ChangeEvent, type FormEvent } from 'react'
import { useTranslation } from 'react-i18next'
import { Alert, Button, Card, Field, Input, PageHeader, Select, Textarea } from '@/components/ui'
import { BRANDING_BUCKET, logoUrlFor, useAssociationSettings, type AssociationSettings } from '@/lib/association'
import { brand } from '@/lib/brand'
import { contrastRatio, isHexColor, readableTextOn } from '@/lib/color'
import { LOCALES } from '@/lib/i18n'
import { supabase } from '@/lib/supabase'
import { SettingsNav } from './SettingsNav'

const LOGO_TYPES = ['image/png', 'image/jpeg', 'image/svg+xml', 'image/webp']
const LOGO_MAX_BYTES = 1024 * 1024

export function AssociationSettingsPage() {
  const { t } = useTranslation()
  const settings = useAssociationSettings()

  return (
    <section className="flex flex-col gap-3">
      <SettingsNav />
      <PageHeader title={t('association.title')} />
      <p className="text-xs text-slate-600">{t('association.description')}</p>
      {settings.error && <Alert tone="error">{t('app.error', { message: settings.error.message })}</Alert>}
      {settings.isLoading && <p className="text-xs">{t('app.loading')}</p>}
      {settings.data && <AssociationForm initial={settings.data} />}
    </section>
  )
}

type FormState = Omit<AssociationSettings, 'membership_fee_amount' | 'logo_path'> & { membership_fee_amount: string }

function AssociationForm({ initial }: { initial: AssociationSettings }) {
  const { t } = useTranslation()
  const queryClient = useQueryClient()
  const [form, setForm] = useState<FormState>({ ...initial, membership_fee_amount: String(initial.membership_fee_amount) })
  const [logoPath, setLogoPath] = useState(initial.logo_path)
  const [saved, setSaved] = useState(false)

  const refresh = () => {
    void queryClient.invalidateQueries({ queryKey: ['association-settings'] })
    void queryClient.invalidateQueries({ queryKey: ['association-public'] })
  }

  const save = useMutation({
    mutationFn: async () => {
      const blank = (v: string | null) => (v && v.trim() ? v.trim() : null)
      const { error } = await supabase
        .from('instance_settings')
        .update({
          short_name: blank(form.short_name),
          legal_name: blank(form.legal_name),
          tax_id: blank(form.tax_id),
          contact_email: blank(form.contact_email),
          bank_details: blank(form.bank_details),
          welcome_email_note: blank(form.welcome_email_note),
          default_locale: form.default_locale,
          membership_fee_amount: Number(form.membership_fee_amount.replace(',', '.')),
          membership_fee_months: Number(form.membership_fee_months),
          primary_color: form.primary_color,
          primary_foreground_color: form.primary_foreground_color,
          accent_color: form.accent_color,
        })
        .eq('id', true)
      if (error) throw error
    },
    onSuccess: () => {
      setSaved(true)
      refresh()
    },
  })

  const uploadLogo = useMutation({
    mutationFn: async (file: File) => {
      if (!LOGO_TYPES.includes(file.type)) throw new Error(t('association.logoType'))
      if (file.size > LOGO_MAX_BYTES) throw new Error(t('association.logoSize'))
      const extension = file.name.split('.').pop()?.toLowerCase() ?? 'png'
      // A new name on every upload avoids stale cached logos.
      const path = `logo-${Date.now()}.${extension}`
      const { error } = await supabase.storage.from(BRANDING_BUCKET).upload(path, file, { contentType: file.type })
      if (error) throw error
      const { error: updateError } = await supabase.from('instance_settings').update({ logo_path: path }).eq('id', true)
      if (updateError) throw updateError
      if (logoPath) await supabase.storage.from(BRANDING_BUCKET).remove([logoPath])
      return path
    },
    onSuccess: (path) => {
      setLogoPath(path)
      refresh()
    },
  })

  const removeLogo = useMutation({
    mutationFn: async () => {
      const { error } = await supabase.from('instance_settings').update({ logo_path: null }).eq('id', true)
      if (error) throw error
      if (logoPath) await supabase.storage.from(BRANDING_BUCKET).remove([logoPath])
    },
    onSuccess: () => {
      setLogoPath(null)
      refresh()
    },
  })

  const set = <K extends keyof FormState>(key: K, value: FormState[K]) => {
    setSaved(false)
    setForm((f) => ({ ...f, [key]: value }))
  }

  function onLogoSelected(e: ChangeEvent<HTMLInputElement>) {
    const file = e.target.files?.[0]
    if (file) uploadLogo.mutate(file)
    e.target.value = ''
  }

  function submit(e: FormEvent) {
    e.preventDefault()
    save.mutate()
  }

  const logoError = uploadLogo.error ?? removeLogo.error

  return (
    <div className="grid gap-3 lg:grid-cols-3">
      <form onSubmit={submit} className="flex flex-col gap-3 lg:col-span-2">
        <Card title={t('association.identity')}>
          <div className="grid gap-2 sm:grid-cols-2">
            <Field label={t('association.shortName')} hint={t('association.shortNameHint')}>
              <Input required maxLength={40} value={form.short_name ?? ''} onChange={(e) => set('short_name', e.target.value)} />
            </Field>
            <Field label={t('association.legalName')} hint={t('association.legalNameHint')}>
              <Input required value={form.legal_name ?? ''} onChange={(e) => set('legal_name', e.target.value)} />
            </Field>
            <Field label={t('association.taxId')}>
              <Input value={form.tax_id ?? ''} onChange={(e) => set('tax_id', e.target.value.toUpperCase())} />
            </Field>
            <Field label={t('association.contactEmail')} hint={t('association.contactEmailHint')}>
              <Input type="email" value={form.contact_email ?? ''} onChange={(e) => set('contact_email', e.target.value)} />
            </Field>
            <Field label={t('association.defaultLocale')}>
              <Select value={form.default_locale} onChange={(e) => set('default_locale', e.target.value)}>
                {LOCALES.map((l) => (
                  <option key={l.code} value={l.code}>
                    {l.label}
                  </option>
                ))}
              </Select>
            </Field>
          </div>
        </Card>

        <Card title={t('association.feeAndPayment')}>
          <div className="grid gap-2 sm:grid-cols-4">
            <Field label={t('association.feeAmount')}>
              <Input
                required
                inputMode="decimal"
                pattern="[0-9]+([.,][0-9]{1,2})?"
                value={form.membership_fee_amount}
                onChange={(e) => set('membership_fee_amount', e.target.value)}
              />
            </Field>
            <Field label={t('association.feeMonths')}>
              <Input
                type="number"
                required
                min={1}
                max={60}
                value={form.membership_fee_months}
                onChange={(e) => set('membership_fee_months', Number(e.target.value))}
              />
            </Field>
            <Field label={t('association.bankDetails')} hint={t('association.bankDetailsHint')} className="sm:col-span-4">
              <Textarea
                rows={5}
                className="font-mono"
                value={form.bank_details ?? ''}
                onChange={(e) => set('bank_details', e.target.value)}
              />
            </Field>
            <Field label={t('association.welcomeNote')} hint={t('association.welcomeNoteHint')} className="sm:col-span-4">
              <Textarea rows={3} value={form.welcome_email_note ?? ''} onChange={(e) => set('welcome_email_note', e.target.value)} />
            </Field>
          </div>
        </Card>

        <ColorsCard
          primary={form.primary_color}
          foreground={form.primary_foreground_color}
          accent={form.accent_color}
          onChange={(colors) => {
            setSaved(false)
            setForm((f) => ({ ...f, ...colors }))
          }}
        />

        {saved && <Alert tone="success">{t('common.saved')}</Alert>}
        {save.error && <Alert tone="error">{t('app.error', { message: save.error.message })}</Alert>}
        <div>
          <Button type="submit" disabled={save.isPending}>
            {t('app.save')}
          </Button>
        </div>
      </form>

      <Card title={t('association.logo')}>
        <div className="flex flex-col items-start gap-3">
          <div className="flex h-28 w-28 items-center justify-center rounded-lg border border-slate-200 bg-slate-50 p-2">
            <img src={logoUrlFor(logoPath)} alt={t('association.logo')} className="max-h-full max-w-full object-contain" />
          </div>
          <p className="text-[11px] text-slate-500">{logoPath ? t('association.logoCustom') : t('association.logoDefault')}</p>
          <label className="inline-flex cursor-pointer items-center rounded-md bg-brand px-2.5 py-1 text-xs font-medium text-brand-foreground hover:opacity-90">
            {uploadLogo.isPending ? t('app.loading') : t('association.uploadLogo')}
            <input type="file" accept={LOGO_TYPES.join(',')} className="sr-only" onChange={onLogoSelected} />
          </label>
          <p className="text-[11px] text-slate-500">{t('association.logoHint')}</p>
          {logoPath && (
            <Button variant="secondary" onClick={() => removeLogo.mutate()} disabled={removeLogo.isPending}>
              {t('association.removeLogo')}
            </Button>
          )}
          {logoError && <Alert tone="error">{t('app.error', { message: logoError.message })}</Alert>}
        </div>
      </Card>
    </div>
  )
}

/** Ready-made colour combinations (all with readable text on the main colour). */
const PRESETS: { key: string; primary: string; foreground: string; accent: string }[] = [
  { key: 'teal', primary: '#0F766E', foreground: '#FFFFFF', accent: '#F59E0B' },
  { key: 'blue', primary: '#1D4ED8', foreground: '#FFFFFF', accent: '#F97316' },
  { key: 'violet', primary: '#6D28D9', foreground: '#FFFFFF', accent: '#FACC15' },
  { key: 'rose', primary: '#BE123C', foreground: '#FFFFFF', accent: '#0EA5E9' },
  { key: 'green', primary: '#15803D', foreground: '#FFFFFF', accent: '#EAB308' },
  { key: 'slate', primary: '#334155', foreground: '#FFFFFF', accent: '#22C55E' },
]

type ColorFields = {
  primary_color: string | null
  primary_foreground_color: string | null
  accent_color: string | null
}

function ColorsCard({
  primary,
  foreground,
  accent,
  onChange,
}: {
  primary: string | null
  foreground: string | null
  accent: string | null
  onChange: (colors: Partial<ColorFields>) => void
}) {
  const { t } = useTranslation()
  const effective = {
    primary: primary ?? brand.colors.primary,
    foreground: foreground ?? brand.colors.primaryForeground,
    accent: accent ?? brand.colors.accent,
  }
  const ratio = contrastRatio(effective.primary, effective.foreground)
  const isDefault = primary === null && foreground === null && accent === null

  return (
    <Card
      title={t('association.colors')}
      actions={
        !isDefault && (
          <Button
            variant="ghost"
            onClick={() => onChange({ primary_color: null, primary_foreground_color: null, accent_color: null })}
          >
            {t('association.resetColors')}
          </Button>
        )
      }
    >
      <div className="flex flex-col gap-3">
        <div className="flex flex-wrap items-center gap-1.5">
          <span className="text-xs text-slate-600">{t('association.presets')}:</span>
          {PRESETS.map((p) => (
            <button
              key={p.key}
              type="button"
              title={t(`association.presetNames.${p.key}`)}
              aria-label={t(`association.presetNames.${p.key}`)}
              className="flex h-7 w-10 overflow-hidden rounded-md border border-slate-300 hover:ring-2 hover:ring-slate-400"
              onClick={() =>
                onChange({ primary_color: p.primary, primary_foreground_color: p.foreground, accent_color: p.accent })
              }
            >
              <span className="flex-[3]" style={{ backgroundColor: p.primary }} />
              <span className="flex-1" style={{ backgroundColor: p.accent }} />
            </button>
          ))}
        </div>

        <div className="grid gap-2 sm:grid-cols-3">
          <ColorField
            label={t('association.primaryColor')}
            hint={t('association.primaryColorHint')}
            value={effective.primary}
            onChange={(v) =>
              onChange({ primary_color: v, primary_foreground_color: foreground ?? readableTextOn(v) })
            }
          />
          <ColorField
            label={t('association.foregroundColor')}
            hint={t('association.foregroundColorHint')}
            value={effective.foreground}
            onChange={(v) => onChange({ primary_foreground_color: v })}
          />
          <ColorField
            label={t('association.accentColor')}
            hint={t('association.accentColorHint')}
            value={effective.accent}
            onChange={(v) => onChange({ accent_color: v })}
          />
        </div>

        <div className="flex flex-col gap-2 rounded-md border border-slate-200 p-2">
          <span className="text-[11px] font-medium text-slate-500">{t('association.preview')}</span>
          <div className="overflow-hidden rounded-md border border-slate-200">
            <div className="h-[3px]" style={{ backgroundColor: effective.accent }} />
            <div className="flex flex-wrap items-center gap-2 bg-white px-2 py-1.5">
              <span
                className="rounded-md px-2.5 py-1 text-xs font-medium"
                style={{ backgroundColor: effective.primary, color: effective.foreground }}
              >
                {t('nav.dashboard')}
              </span>
              <span className="px-2.5 py-1 text-xs text-slate-700">{t('nav.members')}</span>
              <span
                className="ml-auto rounded-md px-2.5 py-1 text-xs font-medium"
                style={{ backgroundColor: effective.primary, color: effective.foreground }}
              >
                + {t('members.new')}
              </span>
              <span className="text-xs underline" style={{ color: effective.primary }}>
                {t('dashboard.open')}
              </span>
            </div>
          </div>
        </div>

        {ratio < 4.5 ? (
          <Alert tone="warning">{t('association.lowContrast', { ratio: ratio.toFixed(1) })}</Alert>
        ) : (
          <p className="text-[11px] text-slate-500">{t('association.contrastOk', { ratio: ratio.toFixed(1) })}</p>
        )}
      </div>
    </Card>
  )
}

function ColorField({
  label,
  hint,
  value,
  onChange,
}: {
  label: string
  hint: string
  value: string
  onChange: (value: string) => void
}) {
  const [text, setText] = useState(value.toUpperCase())
  const [lastValue, setLastValue] = useState(value)
  // Keep the text box in sync when the colour changes elsewhere (preset, reset).
  if (value !== lastValue) {
    setLastValue(value)
    setText(value.toUpperCase())
  }
  return (
    <Field label={label} hint={hint}>
      <div className="flex items-center gap-1.5">
        <input
          type="color"
          aria-label={label}
          className="h-7 w-10 cursor-pointer rounded border border-slate-300"
          value={value}
          onChange={(e) => onChange(e.target.value.toUpperCase())}
        />
        <Input
          className="w-24 font-mono uppercase"
          maxLength={7}
          value={text}
          onChange={(e) => {
            const v = e.target.value.toUpperCase()
            setText(v)
            if (isHexColor(v)) onChange(v)
          }}
        />
      </div>
    </Field>
  )
}
