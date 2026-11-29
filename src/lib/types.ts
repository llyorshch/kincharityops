export type AppRole = 'pending' | 'general' | 'restricted' | 'admin'
export const APP_ROLES: AppRole[] = ['pending', 'general', 'restricted', 'admin']

export type Channel = 'web' | 'email' | 'in_person' | 'phone' | 'whatsapp' | 'social_media' | 'other'
export const CHANNELS: Channel[] = ['web', 'email', 'in_person', 'phone', 'whatsapp', 'social_media', 'other']
/** Channels used to attend families (subset shown in assistance records). */
export const ASSISTANCE_CHANNELS: Channel[] = ['in_person', 'phone', 'whatsapp', 'email']

export type ContactStatus = 'pending' | 'contacted' | 'converted' | 'discarded'
export const CONTACT_STATUSES: ContactStatus[] = ['pending', 'contacted', 'converted', 'discarded']

export type MemberStatus = 'pending_payment' | 'active' | 'exempt' | 'issue' | 'left'
export const MEMBER_STATUSES: MemberStatus[] = ['pending_payment', 'active', 'exempt', 'issue', 'left']

export type MemberOrigin =
  | 'web'
  | 'email'
  | 'phone'
  | 'in_person'
  | 'whatsapp'
  | 'recruitment_campaign'
  | 'partner_agreement'
  | 'board'
  | 'other'
export const MEMBER_ORIGINS: MemberOrigin[] = [
  'web',
  'email',
  'phone',
  'in_person',
  'whatsapp',
  'recruitment_campaign',
  'partner_agreement',
  'board',
  'other',
]

export type DocumentType = 'nif' | 'nie' | 'passport' | 'other'
export const DOCUMENT_TYPES: DocumentType[] = ['nif', 'nie', 'passport', 'other']

export type TitleCategory = 'general' | 'special' | 'none' | 'in_progress'
export const TITLE_CATEGORIES: TitleCategory[] = ['general', 'special', 'none', 'in_progress']

export type FamilyRelationship = 'child' | 'foster_child' | 'other'
export const FAMILY_RELATIONSHIPS: FamilyRelationship[] = ['child', 'foster_child', 'other']

export type Sex = 'female' | 'male' | 'other' | 'unspecified'
export const SEXES: Sex[] = ['female', 'male', 'other', 'unspecified']

export type OrganizationType =
  | 'internal'
  | 'regional_government'
  | 'city_council'
  | 'provincial_council'
  | 'association'
  | 'social_services'
  | 'partner_company'
  | 'supplier'
  | 'other'
export const ORGANIZATION_TYPES: OrganizationType[] = [
  'internal',
  'regional_government',
  'city_council',
  'provincial_council',
  'association',
  'social_services',
  'partner_company',
  'supplier',
  'other',
]

export type Localized = Record<string, string>

export interface Profile {
  id: string
  email: string
  full_name: string | null
  role: AppRole
  locale: string | null
  onboarding_completed_at?: string | null
}

export interface Contact {
  id: string
  contact_number: number
  contacted_on: string
  full_name: string
  email: string | null
  phone: string | null
  entry_channel: Channel
  status: ContactStatus
  member_id: string | null
}

export interface Member {
  id: string
  member_number: number
  joined_on: string
  first_name: string
  last_name: string
  email: string | null
  phone: string | null
  postal_code: string | null
  municipality: string | null
  region_id: string | null
  origin: MemberOrigin | null
  status: MemberStatus
  issue_reason: string | null
  welcome_email_sent_on: string | null
  in_broadcast_groups: boolean
  gdpr_consent_at: string | null
  communications_consent: boolean
  left_on: string | null
  leave_reason: string | null
}

export interface MemberPrivate {
  member_id: string
  document_type: DocumentType | null
  document_number: string | null
  address: string | null
  fee_exempt: boolean
  fee_exemption_reason: string | null
  single_parent_title_number: string | null
  single_parent_title_category: TitleCategory | null
  family_has_care_needs: boolean
  notes: string | null
}

export interface FamilyMember {
  id: string
  member_id: string
  relationship: FamilyRelationship
  birth_year: number
}

export interface Region {
  id: string
  code: string
  name: Localized
  is_active: boolean
}

export interface SpecialZone {
  id: string
  code: string
  name: Localized
  description: Localized | null
  is_active: boolean
}

export interface Tag {
  id: string
  code: string
  name: Localized
  scope: Localized | null
  description: Localized | null
  color: string | null
  is_sensitive: boolean
  is_active: boolean
  sort_order: number
}

export interface ReferralBody {
  id: string
  name: Localized
  organization_id: string | null
  is_active: boolean
}

export interface AssistanceRecord {
  id: string
  occurred_on: string
  member_id: string | null
  contact_id: string | null
  person_name: string | null
  sex: Sex
  channels: Channel[]
  info_membership: boolean
  info_social_action: boolean
  info_activities: boolean
  title_information: boolean
  title_processing: boolean
}

export interface Organization {
  id: string
  name: string
  type: OrganizationType
  municipality: string | null
  region_id: string | null
  phones: string[]
  emails: string[]
  website: string | null
  address: string | null
  agreement: string | null
  notes: string | null
}

export interface OrganizationContact {
  id: string
  organization_id: string
  full_name: string
  position: string | null
  phones: string[]
  emails: string[]
  liaison: string | null
  verified_on: string | null
  notes: string | null
}

const ROLE_RANK: Record<AppRole, number> = { pending: 0, general: 1, restricted: 2, admin: 3 }
export const hasRole = (role: AppRole | undefined, minimum: AppRole) =>
  role !== undefined && ROLE_RANK[role] >= ROLE_RANK[minimum]

export const MEMBER_STATUS_STYLES: Record<MemberStatus, string> = {
  active: 'bg-sky-100 text-sky-900',
  pending_payment: 'bg-slate-100 text-slate-800',
  exempt: 'bg-emerald-100 text-emerald-900',
  issue: 'bg-amber-100 text-amber-900',
  left: 'bg-red-100 text-red-900',
}
