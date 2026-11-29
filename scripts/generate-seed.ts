/**
 * Generates supabase/seed.sql with 100% FICTITIOUS demo data.
 *
 * Never derive demo data from real files. Everything here comes from @faker-js/faker with a fixed seed,
 * e-mail addresses use the reserved example.org domain and phone numbers use a fixed fake prefix.
 *
 * Usage: npm run seed:generate
 */
import { writeFileSync } from 'node:fs'
import { fileURLToPath } from 'node:url'
import { base, en, es, Faker } from '@faker-js/faker'

const faker = new Faker({ locale: [es, en, base] })
faker.seed(20261129)

const DEMO_PASSWORD = 'demo-password'
const out: string[] = []
const q = (v: unknown): string => {
  if (v === null || v === undefined) return 'null'
  if (typeof v === 'number' || typeof v === 'boolean') return String(v)
  if (Array.isArray(v)) return `array[${v.map(q).join(', ')}]`
  if (typeof v === 'object') return `${q(JSON.stringify(v))}::jsonb`
  return `'${String(v).replaceAll("'", "''")}'`
}
const t = (en: string, es: string, caValencia: string) => ({ en, es, 'ca-valencia': caValencia })
const iso = (d: Date) => d.toISOString().slice(0, 10)
const slug = (s: string) =>
  s
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, '.')
    .replace(/^\.|\.$/g, '')
const fakePhone = () => `+34 600 0${faker.string.numeric(2)} ${faker.string.numeric(3)}`
const fakeEmail = (first: string, last: string) =>
  `${slug(first)}.${slug(last)}${faker.number.int({ min: 1, max: 99 })}@example.org`

out.push('-- GENERATED FILE — do not edit by hand. Run `npm run seed:generate`.')
out.push('-- 100% fictitious demo data.')
out.push('')

// --- Demo users ------------------------------------------------------------------------------------
const users: { email: string; name: string; role: string; accounting?: boolean }[] = [
  { email: 'admin@demo.example', name: 'Demo Admin', role: 'admin' },
  { email: 'restricted@demo.example', name: 'Demo Restricted', role: 'restricted' },
  { email: 'general@demo.example', name: 'Demo General', role: 'general' },
  { email: 'accounting@demo.example', name: 'Demo Accounting', role: 'general', accounting: true },
  { email: 'pending@demo.example', name: 'Demo Pending', role: 'pending' },
]
const userIds = users.map(() => faker.string.uuid())
users.forEach((u, i) => {
  const id = userIds[i]
  out.push(`insert into auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at,
  raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_token, recovery_token,
  email_change_token_new, email_change)
values ('00000000-0000-0000-0000-000000000000', ${q(id)}, 'authenticated', 'authenticated', ${q(u.email)},
  extensions.crypt(${q(DEMO_PASSWORD)}, extensions.gen_salt('bf')), now(),
  '{"provider":"email","providers":["email"]}', ${q({ full_name: u.name })}, now(), now(), '', '', '', '');`)
  out.push(`insert into auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
values (gen_random_uuid(), ${q(id)}, ${q(id)}, ${q({ sub: id, email: u.email })}, 'email', now(), now(), now());`)
  out.push(`update public.profiles set role = ${q(u.role)}, can_manage_accounting = ${!!u.accounting} where id = ${q(id)};`)
})
out.push('')

// --- Settings and catalogs -------------------------------------------------------------------------
// The demo credentials are public: nobody may upload files (payment receipts).
out.push('update public.instance_flags set receipt_uploads_enabled = false;')
// Sample privacy notice for the fictitious association. Real instances must write their own.
const privacyPolicy = t(
  [
    'Demo Families Association (fictitious) is the data controller for the personal data of its members and of the people who contact it.',
    'Purpose: managing membership, membership fees and the support provided to families. Legal basis: the membership relationship and, for special categories of data, your explicit consent.',
    'Your data is only accessible to authorised staff of the association and is never sold or shared for marketing purposes. It is stored in the European Union.',
    'Retention: requests that do not result in membership are deleted after 12 months; member data is anonymised 6 years after leaving, except accounting records required by law.',
    'You can exercise your rights of access, rectification, erasure, restriction, portability and objection by writing to info@demo.example. You may also lodge a complaint with your data protection authority.',
    'This is a sample notice for a fictitious organisation.',
  ].join('\n\n'),
  [
    'Demo Families Association (ficticia) es la responsable del tratamiento de los datos personales de sus asociados y de las personas que contactan con ella.',
    'Finalidad: gestionar las altas, las cuotas y la atención a las familias. Base jurídica: la relación asociativa y, para las categorías especiales de datos, tu consentimiento explícito.',
    'Tus datos solo son accesibles para el personal autorizado de la asociación y nunca se venden ni se ceden con fines comerciales. Se almacenan en la Unión Europea.',
    'Conservación: las solicitudes que no terminan en alta se eliminan a los 12 meses; los datos de los asociados se anonimizan 6 años después de la baja, salvo los registros contables exigidos por ley.',
    'Puedes ejercer tus derechos de acceso, rectificación, supresión, limitación, portabilidad y oposición escribiendo a info@demo.example. También puedes reclamar ante la autoridad de protección de datos.',
    'Este es un texto de ejemplo de una organización ficticia.',
  ].join('\n\n'),
  [
    "Demo Families Association (fictícia) és la responsable del tractament de les dades personals dels seus associats i de les persones que hi contacten.",
    'Finalitat: gestionar les altes, les quotes i l’atenció a les famílies. Base jurídica: la relació associativa i, per a les categories especials de dades, el teu consentiment explícit.',
    "Les teues dades només són accessibles per al personal autoritzat de l'associació i mai no es venen ni es cedixen amb finalitats comercials. S'emmagatzemen en la Unió Europea.",
    "Conservació: les sol·licituds que no acaben en alta s'eliminen als 12 mesos; les dades dels associats s'anonimitzen 6 anys després de la baixa, excepte els registres comptables exigits per llei.",
    "Pots exercir els teus drets d'accés, rectificació, supressió, limitació, portabilitat i oposició escrivint a info@demo.example. També pots reclamar davant de l'autoritat de protecció de dades.",
    "Este és un text d'exemple d'una organització fictícia.",
  ].join('\n\n'),
)
out.push(`update public.instance_settings set default_locale = 'en', membership_fee_amount = 25, membership_fee_months = 12,
  short_name = 'Demo Families', legal_name = 'Demo Families Association (fictitious)', tax_id = 'G00000000',
  contact_email = 'info@demo.example',
  bank_details = ${q('Account holder: Demo Families Association\nBank: Example Bank (fictitious)\nIBAN: XX00 0000 0000 0000 0000 0000\nBizum: not available in the demo')},
  retention_contact_months = 12, retention_member_years = 6, privacy_policy_version = 'v1',
  privacy_policy = ${q(privacyPolicy)};`)

const regions = [
  ['north', t('Northern District', 'Distrito Norte', 'Districte Nord')],
  ['central', t('Central District', 'Distrito Centro', 'Districte Centre')],
  ['south', t('Southern District', 'Distrito Sur', 'Districte Sud')],
] as const
const regionIds = regions.map(() => faker.string.uuid())
regions.forEach(([code, name], i) =>
  out.push(`insert into public.regions (id, code, name) values (${q(regionIds[i])}, ${q(code)}, ${q(name)});`),
)

const zoneId = faker.string.uuid()
out.push(
  `insert into public.special_zones (id, code, name, description) values (${q(zoneId)}, 'emergency', ${q(
    t('Emergency-affected area', 'Zona afectada por emergencia', 'Zona afectada per emergència'),
  )}, ${q(t('Families living in an area affected by a natural disaster.', 'Familias que viven en una zona afectada por una catástrofe natural.', 'Famílies que viuen en una zona afectada per una catàstrofe natural.'))});`,
)

const tags = [
  ['A', t('Economic hardship', 'Dificultad económica', 'Dificultat econòmica'), '#FFF2CC', false],
  ['B', t('Housing', 'Vivienda', 'Habitatge'), '#DDEBF7', false],
  ['C', t('Employment and training', 'Empleo y formación', 'Ocupació i formació'), '#E2EFDA', false],
  ['D', t('Education and childcare', 'Educación y conciliación', 'Educació i conciliació'), '#FCE4D6', false],
  ['E', t('Legal advice', 'Asesoría legal', 'Assessoria legal'), '#EDEDED', false],
  ['F', t('Health and care needs', 'Salud y cuidados', 'Salut i cures'), '#F4CCCC', true],
  ['G', t('Violence and protection', 'Violencia y protección', 'Violència i protecció'), '#F4CCCC', true],
] as const
const tagIds = tags.map(() => faker.string.uuid())
tags.forEach(([code, name, color, sensitive], i) =>
  out.push(
    `insert into public.tags (id, code, name, color, is_sensitive, sort_order) values (${q(tagIds[i])}, ${q(code)}, ${q(name)}, ${q(color)}, ${sensitive}, ${i});`,
  ),
)

// --- Knowledge base --------------------------------------------------------------------------------
const orgTypes = ['city_council', 'social_services', 'association', 'partner_company', 'regional_government'] as const
const orgIds: string[] = []
for (let i = 0; i < 12; i++) {
  const id = faker.string.uuid()
  orgIds.push(id)
  const type = orgTypes[i % orgTypes.length]
  const city = faker.location.city()
  const name =
    type === 'city_council'
      ? `Ayuntamiento de ${city}`
      : type === 'social_services'
        ? `Servicios Sociales ${city}`
        : type === 'association'
          ? `Asociación ${faker.helpers.arrayElement(['Familias Unidas', 'Crianza Compartida', 'Red de Apoyo', 'Infancia y Familia', 'Hogar Abierto'])} de ${city}`
          : type === 'partner_company'
            ? faker.company.name()
            : `Consejería de ${faker.commerce.department()}`
  out.push(`insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values (${q(id)}, ${q(name)}, ${q(type)}, ${q(city)}, ${q(faker.helpers.arrayElement(regionIds))}, ${q([fakePhone()])},
  ${q([`info.${i + 1}@example.org`])}, ${q(`https://org${i + 1}.example.org`)}, ${q(faker.location.streetAddress())});`)
  for (let j = 0; j < faker.number.int({ min: 1, max: 2 }); j++) {
    const first = faker.person.firstName()
    const last = faker.person.lastName()
    out.push(`insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values (${q(id)}, ${q(`${first} ${last}`)}, ${q(faker.person.jobTitle())}, ${q([fakePhone()])}, ${q([fakeEmail(first, last)])});`)
  }
}

const referralIds = [
  t('Social services', 'Servicios sociales', 'Serveis socials'),
  t('Employment office', 'Oficina de empleo', "Oficina d'ocupació"),
  t('Education department', 'Departamento de educación', "Departament d'educació"),
  t('Legal aid', 'Asistencia jurídica', 'Assistència jurídica'),
].map((name, i) => {
  const id = faker.string.uuid()
  out.push(
    `insert into public.referral_bodies (id, name, organization_id) values (${q(id)}, ${q(name)}, ${q(orgIds[i])});`,
  )
  return id
})
out.push('')

// --- Contacts and members --------------------------------------------------------------------------
const channels = ['web', 'email', 'phone', 'in_person', 'whatsapp'] as const
const messages = [
  'Would like to join the association.',
  'Single parent with two children, asking about available support.',
  'Asking for information about the single-parent family certificate.',
  'Needs help with housing assistance applications.',
  'Wants to know about upcoming family activities.',
]
const memberIds: string[] = []
const today = new Date('2026-11-29')
for (let i = 0; i < 60; i++) {
  const contactId = faker.string.uuid()
  const first = faker.person.firstName('female')
  const last = `${faker.person.lastName()} ${faker.person.lastName()}`
  const contactedOn = faker.date.between({ from: '2025-01-01', to: today })
  const converted = i < 40
  const status = converted ? 'converted' : faker.helpers.arrayElement(['pending', 'contacted', 'discarded'])
  const channel = faker.helpers.arrayElement(channels)
  const email = fakeEmail(first, last)
  const phone = fakePhone()
  out.push(`insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values (${q(contactId)}, ${q(iso(contactedOn))}, ${q(`${first} ${last}`)}, ${q(email)}, ${q(phone)}, ${q(channel)},
  ${status !== 'pending'}, ${status !== 'pending' ? q('email') : 'null'}, ${q(status === 'converted' ? 'contacted' : status)},
  ${q(iso(contactedOn))}, ${q(iso(contactedOn))}, ${q(iso(contactedOn))});`)
  out.push(
    `insert into public.contact_private (contact_id, message) values (${q(contactId)}, ${q(faker.helpers.arrayElement(messages))});`,
  )

  if (converted) {
    const memberId = faker.string.uuid()
    memberIds.push(memberId)
    const joined = new Date(contactedOn.getTime() + faker.number.int({ min: 1, max: 20 }) * 86400000)
    const memberStatus = faker.helpers.weightedArrayElement([
      { weight: 6, value: 'active' },
      { weight: 2, value: 'pending_payment' },
      { weight: 1, value: 'exempt' },
      { weight: 1, value: 'issue' },
      { weight: 1, value: 'left' },
    ])
    out.push(`insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values (${q(memberId)}, ${q(iso(joined))}, ${q(first)}, ${q(last)}, ${q(email)}, ${q(phone)}, ${q(faker.location.zipCode('#####'))},
  ${q(faker.location.city())}, ${q(faker.helpers.arrayElement(regionIds))}, ${q(channel)}, ${q(memberStatus)},
  ${memberStatus === 'issue' ? q('Possible duplicate: missing ID document') : 'null'}, ${q(contactId)}, ${q(iso(joined))}, true, now(), 'v1',
  ${faker.datatype.boolean()}, ${memberStatus === 'left' ? q(iso(today)) : 'null'});`)
    out.push(`update public.contacts set member_id = ${q(memberId)}, status = 'converted' where id = ${q(contactId)};`)
    out.push(`insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values (${q(memberId)}, ${q(faker.location.streetAddress())}, ${memberStatus === 'exempt'}, ${q(
      faker.helpers.arrayElement(['general', 'special', 'none', 'in_progress']),
    )}, ${faker.datatype.boolean(0.15)});`)
    if (faker.datatype.boolean(0.2)) {
      out.push(
        `insert into public.member_special_zones (member_id, special_zone_id) values (${q(memberId)}, ${q(zoneId)});`,
      )
    }
    for (let k = 0; k < faker.number.int({ min: 1, max: 3 }); k++) {
      out.push(
        `insert into public.family_members (member_id, relationship, birth_year) values (${q(memberId)}, 'child', ${faker.number.int({ min: 2008, max: 2026 })});`,
      )
    }
    if (memberStatus === 'active' || memberStatus === 'left') {
      // One payment per yearly period since joining. Some members skip the last renewal (overdue);
      // the status follows the payments automatically (trigger on membership_fees).
      const skipLastRenewal = memberStatus === 'active' && faker.datatype.boolean(0.3)
      let start = new Date(joined)
      let end = new Date(joined)
      while (start <= today) {
        end = new Date(start)
        end.setFullYear(end.getFullYear() + 1)
        const isRenewal = start.getTime() !== joined.getTime()
        if (isRenewal && skipLastRenewal && end > today) break
        const paidOn = new Date(start.getTime() + faker.number.int({ min: 0, max: 10 }) * 86400000)
        out.push(`insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values (${q(memberId)}, ${q(iso(paidOn < today ? paidOn : start))}, 25, ${q(faker.helpers.arrayElement(['bizum', 'bank_transfer', 'bank_transfer', 'cash']))},
  ${q(iso(start))}, ${q(iso(end))}, ${isRenewal ? q('Renewal') : 'null'});`)
        if (memberStatus === 'left') break
        start = end
      }
      if (memberStatus === 'active') {
        out.push(
          `insert into public.member_cards (member_id, issued_on, expires_on) values (${q(memberId)}, ${q(iso(joined))}, ${q(iso(end))});`,
        )
      }
    }
  }
}
// --- Duplicates (for the duplicate review) and former members (for the retention policy) -----------
const memberInsert = (m: {
  id: string
  joined: string
  first: string
  last: string
  email: string | null
  phone: string | null
  status: string
  issueReason?: string
  duplicateOf?: string
  leftOn?: string
}) =>
  `insert into public.members (id, joined_on, first_name, last_name, email, phone, municipality, region_id, origin, status,
  issue_reason, possible_duplicate_of, gdpr_consent_at, gdpr_consent_version, left_on, leave_reason)
values (${q(m.id)}, ${q(m.joined)}, ${q(m.first)}, ${q(m.last)}, ${q(m.email)}, ${q(m.phone)}, ${q(faker.location.city())},
  ${q(faker.helpers.arrayElement(regionIds))}, 'phone', ${q(m.status)}, ${q(m.issueReason ?? null)}, ${q(m.duplicateOf ?? null)},
  now(), 'v1', ${q(m.leftOn ?? null)}, ${q(m.leftOn ? 'Voluntary' : null)});`

// 1) Same family registered twice by phone: second record without the second surname, flagged.
const dupPhone = fakePhone()
const dupA = faker.string.uuid()
const dupB = faker.string.uuid()
out.push(memberInsert({ id: dupA, joined: '2025-03-10', first: 'Lucía', last: 'Navarro Gil', email: 'lucia.navarro.gil@example.org', phone: dupPhone, status: 'pending_payment' }))
out.push(memberInsert({ id: dupB, joined: '2026-10-02', first: 'Lucia', last: 'Navarro', email: null, phone: dupPhone, status: 'issue', issueReason: 'Possible duplicate: registered again by phone', duplicateOf: dupA }))
// 2) Same e-mail, name typed differently.
const dupEmail = 'rocio.martin.vidal@example.org'
out.push(memberInsert({ id: faker.string.uuid(), joined: '2025-06-01', first: 'Rocío', last: 'Martín Vidal', email: dupEmail, phone: fakePhone(), status: 'pending_payment' }))
out.push(memberInsert({ id: faker.string.uuid(), joined: '2026-09-15', first: 'Rocio', last: 'Martin', email: dupEmail.toUpperCase(), phone: null, status: 'pending_payment' }))
// 3) Very similar names only (could be different people: to be reviewed).
out.push(memberInsert({ id: faker.string.uuid(), joined: '2025-11-20', first: 'María José', last: 'García López', email: null, phone: fakePhone(), status: 'pending_payment' }))
out.push(memberInsert({ id: faker.string.uuid(), joined: '2026-05-04', first: 'Maria Jose', last: 'Garcia Lopez', email: null, phone: fakePhone(), status: 'pending_payment' }))
// 4) A pending contact who is already a member (same e-mail): shown when converting it.
out.push(`insert into public.contacts (contacted_on, full_name, email, phone, entry_channel, status, created_at, updated_at)
values ('2026-11-20', 'Lucía Navarro', 'lucia.navarro.gil@example.org', null, 'web', 'pending', '2026-11-20', '2026-11-20');`)
// Fees about to expire (renewal reminders).
for (const [joined, end] of [['2025-12-05', '2026-12-05'], ['2025-12-18', '2026-12-18']]) {
  const id = faker.string.uuid()
  const first = faker.person.firstName('female')
  const last = `${faker.person.lastName()} ${faker.person.lastName()}`
  out.push(memberInsert({ id, joined, first, last, email: fakeEmail(first, last), phone: fakePhone(), status: 'active' }))
  out.push(`insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values (${q(id)}, ${q(joined)}, 25, 'bizum', ${q(joined)}, ${q(end)});`)
}
// Former members who left long ago: candidates for anonymisation under the retention policy.
for (const leftOn of ['2018-06-30', '2019-12-31']) {
  const id = faker.string.uuid()
  const first = faker.person.firstName('female')
  const last = `${faker.person.lastName()} ${faker.person.lastName()}`
  out.push(memberInsert({ id, joined: '2016-01-15', first, last, email: fakeEmail(first, last), phone: fakePhone(), status: 'left', leftOn }))
  out.push(`insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values (${q(id)}, '2017-01-15', 25, 'cash', '2017-01-15', '2018-01-15');`)
}

out.push(`select setval('public.member_number_seq', (select max(member_number) from public.members));`)
out.push('')

// --- Assistance records ----------------------------------------------------------------------------
const procedures = [
  'Information about the single-parent family certificate.',
  'Help filling in a housing assistance application.',
  'Guidance on tax deductions for single-parent families.',
  'Information about summer school grants.',
  'Enrolment in employment training courses.',
]
for (let i = 0; i < 120; i++) {
  const id = faker.string.uuid()
  const linked = faker.datatype.boolean(0.7)
  out.push(`insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values (${q(id)}, ${q(iso(faker.date.between({ from: '2026-01-01', to: today })))},
  ${linked ? q(faker.helpers.arrayElement(memberIds)) : 'null'}, ${linked ? 'null' : q(faker.person.fullName())},
  ${q(faker.helpers.weightedArrayElement([{ weight: 9, value: 'female' }, { weight: 1, value: 'male' }]))},
  array[${q(faker.helpers.arrayElement(channels))}]::public.channel[], ${faker.datatype.boolean()}, ${faker.datatype.boolean()},
  ${faker.datatype.boolean()}, ${faker.datatype.boolean()}, ${faker.datatype.boolean(0.3)});`)
  out.push(
    `insert into public.assistance_record_private (record_id, procedures) values (${q(id)}, ${q(faker.helpers.arrayElement(procedures))});`,
  )
  const chosen = faker.helpers.arrayElements(tagIds.slice(0, 5), { min: 1, max: 2 })
  if (faker.datatype.boolean(0.1)) chosen.push(faker.helpers.arrayElement(tagIds.slice(5)))
  chosen.forEach((tag) =>
    out.push(`insert into public.assistance_record_tags (record_id, tag_id) values (${q(id)}, ${q(tag)});`),
  )
  if (faker.datatype.boolean(0.3)) {
    out.push(
      `insert into public.assistance_record_referrals (record_id, referral_body_id) values (${q(id)}, ${q(faker.helpers.arrayElement(referralIds))});`,
    )
  }
}

// Keep the demo current: the data above is written as of SEED_DATE; shift every date so that it looks
// as if the seed had been generated on the day it is loaded (the demo is reset every night).
out.push(`set session_replication_role = replica;
do $$
declare
  d integer := current_date - date ${q(iso(today))};
  i interval := (current_date - date ${q(iso(today))}) * interval '1 day';
begin
  if d = 0 then return; end if;
  update public.contacts set contacted_on = contacted_on + d, responded_on = responded_on + d,
    created_at = created_at + i, updated_at = updated_at + i, gdpr_consent_at = gdpr_consent_at + i;
  update public.members set joined_on = joined_on + d, welcome_email_sent_on = welcome_email_sent_on + d,
    left_on = left_on + d, gdpr_consent_at = gdpr_consent_at + i;
  update public.membership_fees set paid_on = paid_on + d, period_start = period_start + d, period_end = period_end + d;
  update public.member_cards set issued_on = issued_on + d, expires_on = expires_on + d;
  update public.assistance_records set occurred_on = occurred_on + d;
end;
$$;
set session_replication_role = origin;
select public.sync_all_member_fee_statuses();`)

// The seed itself should not pollute the audit log.
out.push('')
out.push('truncate public.audit_log;')

const target = fileURLToPath(new URL('../supabase/seed.sql', import.meta.url))
writeFileSync(target, out.join('\n') + '\n')
console.log(`Wrote ${target}`)
