import { describe, expect, it } from 'vitest'
import { LOCALES, renderWelcomeEmail, type WelcomeEmailData } from './templates'

const data: WelcomeEmailData = {
  associationName: 'Demo Families',
  legalName: 'Demo Families Association',
  taxId: 'G00000000',
  contactEmail: 'info@demo.example',
  memberFirstName: 'Ana',
  memberFullName: 'Ana Example',
  memberNumber: 42,
  feeAmount: '25,00 €',
  feeMonths: 12,
  bankDetails: 'IBAN: XX00 0000\n<script>alert(1)</script>',
  paymentReference: '42 Ana Example',
  note: null,
}

describe('welcome e-mail', () => {
  it.each(LOCALES)('%s includes member number, fee, bank details and reference', (locale) => {
    const email = renderWelcomeEmail(locale, data)
    expect(email.subject).toContain('42')
    for (const part of [email.text, email.html]) {
      expect(part).toContain('25,00 €')
      expect(part).toContain('IBAN: XX00 0000')
      expect(part).toContain('42 Ana Example')
      expect(part).toContain('Demo Families Association')
    }
  })

  it('escapes HTML coming from the settings', () => {
    const { html } = renderWelcomeEmail('es', data)
    expect(html).not.toContain('<script>')
    expect(html).toContain('&lt;script&gt;')
  })

  it('explains that payment details will follow when there are none', () => {
    const { text } = renderWelcomeEmail('es', { ...data, bankDetails: null })
    expect(text).toContain('se pondrá en contacto')
    expect(text).not.toContain('Concepto')
  })
})
