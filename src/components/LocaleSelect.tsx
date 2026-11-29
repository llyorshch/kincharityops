import { useTranslation } from 'react-i18next'
import { Field, Select } from '@/components/ui'
import { LOCALES } from '@/lib/i18n'

/** Language of an e-mail sent to a member. */
export function LocaleSelect({ value, onChange }: { value: string; onChange: (locale: string) => void }) {
  const { t } = useTranslation()
  return (
    <Field label={t('email.language')}>
      <Select value={value} onChange={(e) => onChange(e.target.value)}>
        {LOCALES.map((l) => (
          <option key={l.code} value={l.code}>
            {l.label}
          </option>
        ))}
      </Select>
    </Field>
  )
}
