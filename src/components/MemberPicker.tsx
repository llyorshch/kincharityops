import { useQuery } from '@tanstack/react-query'
import { useState } from 'react'
import { useTranslation } from 'react-i18next'
import { searchTerm } from '@/lib/format'
import { supabase } from '@/lib/supabase'
import { useDebounced } from '@/lib/useDebounced'
import { Button, Input } from './ui'

export interface MemberOption {
  id: string
  member_number: number
  first_name: string
  last_name: string
}

export const memberLabel = (m: MemberOption) => `#${m.member_number} · ${m.first_name} ${m.last_name}`

/** Search-as-you-type selector for a member (by number, name or e-mail). */
export function MemberPicker({
  value,
  onChange,
}: {
  value: MemberOption | null
  onChange: (member: MemberOption | null) => void
}) {
  const { t } = useTranslation()
  const [query, setQuery] = useState('')
  const term = useDebounced(searchTerm(query))

  const results = useQuery({
    queryKey: ['member-picker', term],
    enabled: term.length > 0,
    queryFn: async () => {
      let q = supabase.from('members').select('id, member_number, first_name, last_name').limit(8)
      q = /^\d+$/.test(term)
        ? q.eq('member_number', Number(term))
        : q.or(`first_name.ilike.%${term}%,last_name.ilike.%${term}%,email.ilike.%${term}%`)
      const { data, error } = await q.order('member_number')
      if (error) throw error
      return data as MemberOption[]
    },
  })

  if (value) {
    return (
      <div className="flex items-center gap-2">
        <span className="rounded-md bg-slate-100 px-2 py-1 text-sm">{memberLabel(value)}</span>
        <Button variant="ghost" onClick={() => onChange(null)}>
          {t('memberPicker.change')}
        </Button>
      </div>
    )
  }

  return (
    <div className="relative">
      <Input
        type="search"
        className="w-full"
        placeholder={t('memberPicker.placeholder')}
        aria-label={t('memberPicker.placeholder')}
        value={query}
        onChange={(e) => setQuery(e.target.value)}
      />
      {term && results.data && (
        <ul className="absolute z-10 mt-1 max-h-60 w-full overflow-auto rounded-md border border-slate-200 bg-white text-sm shadow">
          {results.data.length === 0 && <li className="px-2 py-1 text-slate-500">{t('memberPicker.noResults')}</li>}
          {results.data.map((m) => (
            <li key={m.id}>
              <button
                type="button"
                className="w-full px-2 py-1 text-left hover:bg-slate-100"
                onClick={() => {
                  onChange(m)
                  setQuery('')
                }}
              >
                {memberLabel(m)}
              </button>
            </li>
          ))}
        </ul>
      )}
    </div>
  )
}
