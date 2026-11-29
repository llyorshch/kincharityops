import { useQuery } from '@tanstack/react-query'
import { useTranslation } from 'react-i18next'
import { Link } from 'react-router'
import { Badge, Button } from '@/components/ui'
import { supabase } from '@/lib/supabase'
import { useDebounced } from '@/lib/useDebounced'

export interface DuplicateMatch {
  kind: 'member' | 'contact'
  id: string
  number: number
  full_name: string
  email: string | null
  phone: string | null
  status: string
  reasons: ('document' | 'email' | 'phone' | 'name')[]
  score: number
}

/**
 * Live duplicate check for member and contact forms: looks for existing members and contacts with the same
 * ID document, e-mail or phone, or a very similar name. Matching runs in the database with the user's
 * permissions (ID documents are only compared for users who may read them).
 */
export function DuplicateWarning({
  name,
  email,
  phone,
  document,
  excludeMemberId,
  excludeContactId,
  onMarkDuplicate,
}: {
  name: string
  email?: string | null
  phone?: string | null
  document?: string | null
  excludeMemberId?: string
  excludeContactId?: string
  /** When set, member matches offer "flag as duplicate of this member". */
  onMarkDuplicate?: (match: DuplicateMatch) => void
}) {
  const { t } = useTranslation()
  // Debounce a string: a new object on every render would restart the timer forever.
  const key = useDebounced(
    JSON.stringify({
      name: name.trim(),
      email: email?.trim() || null,
      phone: (phone ?? '').replace(/\D/g, '').length >= 9 ? phone!.trim() : null,
      document: document?.trim() || null,
    }),
    500,
  )
  const input = JSON.parse(key) as { name: string; email: string | null; phone: string | null; document: string | null }
  const enabled = input.name.length >= 5 || !!input.email || !!input.phone || !!input.document

  const matches = useQuery({
    queryKey: ['duplicates', key, excludeMemberId, excludeContactId],
    enabled,
    staleTime: 30_000,
    queryFn: async () => {
      const { data, error } = await supabase.rpc('find_duplicates', {
        p_name: input.name || null,
        p_email: input.email,
        p_phone: input.phone,
        p_document: input.document,
        p_exclude_member: excludeMemberId ?? null,
        p_exclude_contact: excludeContactId ?? null,
      })
      if (error) throw error
      return data as DuplicateMatch[]
    },
  })

  if (!enabled || !matches.data || matches.data.length === 0) return null

  return (
    <div role="status" className="rounded-md border border-amber-200 bg-amber-50 px-2.5 py-1.5 text-xs text-amber-900">
      <p className="font-medium">{t('duplicates.warningTitle')}</p>
      <ul className="mt-1 flex flex-col gap-1">
        {matches.data.map((m) => (
          <li key={`${m.kind}-${m.id}`} className="flex flex-wrap items-center gap-1.5">
            <Link
              to={m.kind === 'member' ? `/members/${m.id}` : `/contacts/${m.id}`}
              target="_blank"
              className="font-medium underline"
            >
              {t(m.kind === 'member' ? 'duplicates.memberLabel' : 'duplicates.contactLabel', { number: m.number })} ·{' '}
              {m.full_name}
            </Link>
            {m.reasons.map((r) => (
              <Badge key={r} className="bg-amber-100 text-amber-900">
                {t(`duplicates.reason.${r}`)}
              </Badge>
            ))}
            {onMarkDuplicate && m.kind === 'member' && (
              <Button variant="ghost" className="ml-auto" onClick={() => onMarkDuplicate(m)}>
                {t('duplicates.markAsDuplicate')}
              </Button>
            )}
          </li>
        ))}
      </ul>
    </div>
  )
}
