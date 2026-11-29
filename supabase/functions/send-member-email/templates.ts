export type Locale = 'en' | 'es' | 'ca-valencia'
export const LOCALES: Locale[] = ['en', 'es', 'ca-valencia']

export interface WelcomeEmailData {
  associationName: string
  legalName: string
  taxId: string | null
  contactEmail: string | null
  memberFirstName: string
  memberFullName: string
  memberNumber: number
  feeAmount: string
  feeMonths: number
  bankDetails: string | null
  paymentReference: string
  note: string | null
}

interface Strings {
  subject: (d: WelcomeEmailData) => string
  greeting: (d: WelcomeEmailData) => string
  intro: (d: WelcomeEmailData) => string
  memberNumber: string
  feeTitle: string
  fee: (d: WelcomeEmailData) => string
  bankTitle: string
  reference: string
  noBankDetails: string
  receipt: string
  difficulties: string
  contact: (email: string) => string
  closing: string
  footer: (d: WelcomeEmailData) => string
}

const STRINGS: Record<Locale, Strings> = {
  en: {
    subject: (d) => `Welcome to ${d.associationName} – membership no. ${d.memberNumber}`,
    greeting: (d) => `Dear ${d.memberFirstName},`,
    intro: (d) =>
      `Thank you for joining ${d.associationName}. Your registration has been recorded and you have been assigned the following membership number:`,
    memberNumber: 'Membership number',
    feeTitle: 'Annual membership fee',
    fee: (d) => `To complete your membership, please pay the membership fee of ${d.feeAmount}, valid for ${d.feeMonths} months.`,
    bankTitle: 'Payment details',
    reference: 'Payment reference',
    noBankDetails: 'The association will contact you with the payment details.',
    receipt: 'Once you have paid, please reply to this e-mail with the payment receipt so that we can confirm your membership.',
    difficulties:
      'If you are going through financial difficulties, please contact us: economic hardship should never be an obstacle to being part of the association.',
    contact: (email) => `For any questions, write to ${email}.`,
    closing: 'Kind regards,',
    footer: (d) => `${d.legalName}${d.taxId ? ` · ${d.taxId}` : ''}. You receive this e-mail because you have registered as a member.`,
  },
  es: {
    subject: (d) => `Bienvenida a ${d.associationName} – asociado nº ${d.memberNumber}`,
    greeting: (d) => `Hola, ${d.memberFirstName}:`,
    intro: (d) =>
      `Gracias por formar parte de ${d.associationName}. Hemos registrado tu alta y te hemos asignado el siguiente número de asociado:`,
    memberNumber: 'Número de asociado',
    feeTitle: 'Cuota anual',
    fee: (d) => `Para completar tu alta, abona la cuota de ${d.feeAmount}, con una validez de ${d.feeMonths} meses.`,
    bankTitle: 'Datos para el pago',
    reference: 'Concepto',
    noBankDetails: 'La asociación se pondrá en contacto contigo para indicarte cómo realizar el pago.',
    receipt: 'Una vez realizado el pago, responde a este correo con el justificante para que podamos confirmar tu alta.',
    difficulties:
      'Si atraviesas dificultades económicas, ponte en contacto con nosotros: la situación económica nunca debe ser un impedimento para formar parte de la asociación.',
    contact: (email) => `Para cualquier duda, escríbenos a ${email}.`,
    closing: 'Un saludo,',
    footer: (d) => `${d.legalName}${d.taxId ? ` · ${d.taxId}` : ''}. Recibes este correo porque te has dado de alta como asociado.`,
  },
  'ca-valencia': {
    subject: (d) => `Benvinguda a ${d.associationName} – associat núm. ${d.memberNumber}`,
    greeting: (d) => `Hola, ${d.memberFirstName}:`,
    intro: (d) =>
      `Gràcies per formar part de ${d.associationName}. Hem registrat la teua alta i t'hem assignat el número d'associat següent:`,
    memberNumber: "Número d'associat",
    feeTitle: 'Quota anual',
    fee: (d) => `Per a completar la teua alta, abona la quota de ${d.feeAmount}, amb una validesa de ${d.feeMonths} mesos.`,
    bankTitle: 'Dades per al pagament',
    reference: 'Concepte',
    noBankDetails: "L'associació es posarà en contacte amb tu per a indicar-te com fer el pagament.",
    receipt: 'Una vegada fet el pagament, respon a este correu amb el justificant perquè puguem confirmar la teua alta.',
    difficulties:
      "Si passes per dificultats econòmiques, posa't en contacte amb nosaltres: la situació econòmica mai no ha de ser un impediment per a formar part de l'associació.",
    contact: (email) => `Per a qualsevol dubte, escriu-nos a ${email}.`,
    closing: 'Una salutació,',
    footer: (d) => `${d.legalName}${d.taxId ? ` · ${d.taxId}` : ''}. Reps este correu perquè t'has donat d'alta com a associat.`,
  },
}

const escapeHtml = (s: string) =>
  s.replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('>', '&gt;').replaceAll('"', '&quot;')

export function renderWelcomeEmail(locale: Locale, d: WelcomeEmailData) {
  const s = STRINGS[locale]
  const text = [
    s.greeting(d),
    '',
    s.intro(d),
    `${s.memberNumber}: ${d.memberNumber}`,
    '',
    `${s.feeTitle}`,
    s.fee(d),
    '',
    `${s.bankTitle}`,
    d.bankDetails ?? s.noBankDetails,
    ...(d.bankDetails ? [`${s.reference}: ${d.paymentReference}`] : []),
    '',
    s.receipt,
    s.difficulties,
    ...(d.note ? ['', d.note] : []),
    ...(d.contactEmail ? ['', s.contact(d.contactEmail)] : []),
    '',
    s.closing,
    d.associationName,
    '',
    '--',
    s.footer(d),
  ].join('\n')

  const p = (content: string) => `<p style="margin:0 0 12px">${content}</p>`
  const html = `<!doctype html>
<html lang="${locale === 'ca-valencia' ? 'ca' : locale}">
<body style="margin:0;padding:24px;background:#f8fafc;font-family:system-ui,-apple-system,'Segoe UI',Roboto,sans-serif;font-size:14px;line-height:1.5;color:#0f172a">
  <div style="max-width:560px;margin:0 auto;background:#ffffff;border:1px solid #e2e8f0;border-radius:8px;padding:24px">
    ${p(escapeHtml(s.greeting(d)))}
    ${p(escapeHtml(s.intro(d)))}
    <p style="margin:0 0 16px;font-size:18px"><strong>${escapeHtml(s.memberNumber)}: ${d.memberNumber}</strong></p>
    <h2 style="margin:16px 0 8px;font-size:15px">${escapeHtml(s.feeTitle)}</h2>
    ${p(escapeHtml(s.fee(d)))}
    <h2 style="margin:16px 0 8px;font-size:15px">${escapeHtml(s.bankTitle)}</h2>
    ${
      d.bankDetails
        ? `<div style="margin:0 0 8px;padding:12px;background:#f1f5f9;border-radius:6px;white-space:pre-line;font-family:ui-monospace,Consolas,monospace">${escapeHtml(d.bankDetails)}</div>
    ${p(`${escapeHtml(s.reference)}: <strong>${escapeHtml(d.paymentReference)}</strong>`)}`
        : p(escapeHtml(s.noBankDetails))
    }
    ${p(escapeHtml(s.receipt))}
    ${p(escapeHtml(s.difficulties))}
    ${d.note ? `<div style="margin:0 0 12px;white-space:pre-line">${escapeHtml(d.note)}</div>` : ''}
    ${d.contactEmail ? p(escapeHtml(s.contact(d.contactEmail))) : ''}
    ${p(`${escapeHtml(s.closing)}<br>${escapeHtml(d.associationName)}`)}
  </div>
  <p style="max-width:560px;margin:12px auto 0;font-size:11px;color:#64748b">${escapeHtml(s.footer(d))}</p>
</body>
</html>`

  return { subject: s.subject(d), text, html }
}

// ---------------------------------------------------------------------------------------------------
// Fee renewal reminder
// ---------------------------------------------------------------------------------------------------
export type FeeReminderState = 'expiring' | 'overdue' | 'never_paid'

export interface FeeReminderData {
  associationName: string
  legalName: string
  taxId: string | null
  contactEmail: string | null
  memberFirstName: string
  memberNumber: number
  feeAmount: string
  feeMonths: number
  bankDetails: string | null
  paymentReference: string
  state: FeeReminderState
  /** Formatted end of the last paid period (null when there is no payment). */
  paidUntil: string | null
}

interface ReminderStrings {
  subject: (d: FeeReminderData) => string
  greeting: (d: FeeReminderData) => string
  status: (d: FeeReminderData) => string
  request: (d: FeeReminderData) => string
  bankTitle: string
  reference: string
  noBankDetails: string
  receipt: string
  alreadyPaid: string
  difficulties: string
  contact: (email: string) => string
  closing: string
  footer: (d: FeeReminderData) => string
}

const REMINDER_STRINGS: Record<Locale, ReminderStrings> = {
  en: {
    subject: (d) => `${d.associationName}: membership fee renewal – membership no. ${d.memberNumber}`,
    greeting: (d) => `Dear ${d.memberFirstName},`,
    status: (d) =>
      d.state === 'expiring'
        ? `Your membership fee is valid until ${d.paidUntil}.`
        : d.state === 'overdue'
          ? `Your membership fee expired on ${d.paidUntil}.`
          : 'We have not yet received the payment of your membership fee.',
    request: (d) =>
      `To keep your membership active, please pay the fee of ${d.feeAmount}, valid for ${d.feeMonths} months.`,
    bankTitle: 'Payment details',
    reference: 'Payment reference',
    noBankDetails: 'Reply to this e-mail and we will tell you how to pay.',
    receipt: 'Once you have paid, please reply to this e-mail with the payment receipt.',
    alreadyPaid: 'If you have already paid, thank you, and please ignore this message.',
    difficulties:
      'If you are going through financial difficulties, please contact us: economic hardship should never be an obstacle to being part of the association.',
    contact: (email) => `For any questions, write to ${email}.`,
    closing: 'Kind regards,',
    footer: (d) => `${d.legalName}${d.taxId ? ` · ${d.taxId}` : ''}. You receive this e-mail because you are a member.`,
  },
  es: {
    subject: (d) => `${d.associationName}: renovación de la cuota – asociado nº ${d.memberNumber}`,
    greeting: (d) => `Hola, ${d.memberFirstName}:`,
    status: (d) =>
      d.state === 'expiring'
        ? `Tu cuota de asociado es válida hasta el ${d.paidUntil}.`
        : d.state === 'overdue'
          ? `Tu cuota de asociado venció el ${d.paidUntil}.`
          : 'Todavía no nos consta el pago de tu cuota de asociado.',
    request: (d) =>
      `Para mantener tu alta, abona la cuota de ${d.feeAmount}, con una validez de ${d.feeMonths} meses.`,
    bankTitle: 'Datos para el pago',
    reference: 'Concepto',
    noBankDetails: 'Responde a este correo y te indicaremos cómo realizar el pago.',
    receipt: 'Una vez realizado el pago, responde a este correo con el justificante.',
    alreadyPaid: 'Si ya has realizado el pago, gracias, y no tengas en cuenta este mensaje.',
    difficulties:
      'Si atraviesas dificultades económicas, ponte en contacto con nosotros: la situación económica nunca debe ser un impedimento para formar parte de la asociación.',
    contact: (email) => `Para cualquier duda, escríbenos a ${email}.`,
    closing: 'Un saludo,',
    footer: (d) => `${d.legalName}${d.taxId ? ` · ${d.taxId}` : ''}. Recibes este correo porque eres asociado.`,
  },
  'ca-valencia': {
    subject: (d) => `${d.associationName}: renovació de la quota – associat núm. ${d.memberNumber}`,
    greeting: (d) => `Hola, ${d.memberFirstName}:`,
    status: (d) =>
      d.state === 'expiring'
        ? `La teua quota d'associat és vàlida fins al ${d.paidUntil}.`
        : d.state === 'overdue'
          ? `La teua quota d'associat va véncer el ${d.paidUntil}.`
          : "Encara no ens consta el pagament de la teua quota d'associat.",
    request: (d) =>
      `Per a mantindre la teua alta, abona la quota de ${d.feeAmount}, amb una validesa de ${d.feeMonths} mesos.`,
    bankTitle: 'Dades per al pagament',
    reference: 'Concepte',
    noBankDetails: "Respon a este correu i t'indicarem com fer el pagament.",
    receipt: 'Una vegada fet el pagament, respon a este correu amb el justificant.',
    alreadyPaid: 'Si ja has fet el pagament, gràcies, i no tingues en compte este missatge.',
    difficulties:
      "Si passes per dificultats econòmiques, posa't en contacte amb nosaltres: la situació econòmica mai no ha de ser un impediment per a formar part de l'associació.",
    contact: (email) => `Per a qualsevol dubte, escriu-nos a ${email}.`,
    closing: 'Una salutació,',
    footer: (d) => `${d.legalName}${d.taxId ? ` · ${d.taxId}` : ''}. Reps este correu perquè eres associat.`,
  },
}

export function renderFeeReminderEmail(locale: Locale, d: FeeReminderData) {
  const s = REMINDER_STRINGS[locale]
  const text = [
    s.greeting(d),
    '',
    s.status(d),
    s.request(d),
    '',
    s.bankTitle,
    d.bankDetails ?? s.noBankDetails,
    ...(d.bankDetails ? [`${s.reference}: ${d.paymentReference}`] : []),
    '',
    s.receipt,
    s.alreadyPaid,
    s.difficulties,
    ...(d.contactEmail ? ['', s.contact(d.contactEmail)] : []),
    '',
    s.closing,
    d.associationName,
    '',
    '--',
    s.footer(d),
  ].join('\n')

  const p = (content: string) => `<p style="margin:0 0 12px">${content}</p>`
  const html = `<!doctype html>
<html lang="${locale === 'ca-valencia' ? 'ca' : locale}">
<body style="margin:0;padding:24px;background:#f8fafc;font-family:system-ui,-apple-system,'Segoe UI',Roboto,sans-serif;font-size:14px;line-height:1.5;color:#0f172a">
  <div style="max-width:560px;margin:0 auto;background:#ffffff;border:1px solid #e2e8f0;border-radius:8px;padding:24px">
    ${p(escapeHtml(s.greeting(d)))}
    ${p(`<strong>${escapeHtml(s.status(d))}</strong>`)}
    ${p(escapeHtml(s.request(d)))}
    <h2 style="margin:16px 0 8px;font-size:15px">${escapeHtml(s.bankTitle)}</h2>
    ${
      d.bankDetails
        ? `<div style="margin:0 0 8px;padding:12px;background:#f1f5f9;border-radius:6px;white-space:pre-line;font-family:ui-monospace,Consolas,monospace">${escapeHtml(d.bankDetails)}</div>
    ${p(`${escapeHtml(s.reference)}: <strong>${escapeHtml(d.paymentReference)}</strong>`)}`
        : p(escapeHtml(s.noBankDetails))
    }
    ${p(escapeHtml(s.receipt))}
    ${p(escapeHtml(s.alreadyPaid))}
    ${p(escapeHtml(s.difficulties))}
    ${d.contactEmail ? p(escapeHtml(s.contact(d.contactEmail))) : ''}
    ${p(`${escapeHtml(s.closing)}<br>${escapeHtml(d.associationName)}`)}
  </div>
  <p style="max-width:560px;margin:12px auto 0;font-size:11px;color:#64748b">${escapeHtml(s.footer(d))}</p>
</body>
</html>`

  return { subject: s.subject(d), text, html }
}
