import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { useTranslation } from 'react-i18next'
import { Alert, Checkbox, Select } from '@/components/ui'
import { supabase } from '@/lib/supabase'
import { APP_ROLES, type AppRole, type Profile } from '@/lib/types'

export function UsersPage() {
  const { t } = useTranslation()
  const queryClient = useQueryClient()
  const users = useQuery({
    queryKey: ['profiles'],
    queryFn: async () => {
      const { data, error } = await supabase.from('profiles').select('id, email, full_name, role, locale, can_manage_accounting').order('created_at')
      if (error) throw error
      return data as Profile[]
    },
  })
  const updateRole = useMutation({
    mutationFn: async ({ id, ...changes }: { id: string; role?: AppRole; can_manage_accounting?: boolean }) => {
      const { error } = await supabase.from('profiles').update(changes).eq('id', id)
      if (error) throw error
    },
    onSuccess: () => void queryClient.invalidateQueries({ queryKey: ['profiles'] }),
  })

  return (
    <section className="flex flex-col gap-4">
      <h1 className="text-2xl font-bold">{t('users.title')}</h1>
      {users.error && <Alert tone="error">{t('app.error', { message: users.error.message })}</Alert>}
      {updateRole.error && <Alert tone="error">{t('app.error', { message: updateRole.error.message })}</Alert>}
      {updateRole.isSuccess && <Alert tone="success">{t('users.updated')}</Alert>}
      {users.data && (
        <div className="overflow-x-auto rounded-lg border border-slate-200 bg-white">
          <table className="w-full text-left text-sm">
            <thead className="bg-slate-100 text-slate-700">
              <tr>
                <th className="px-3 py-2">{t('users.email')}</th>
                <th className="px-3 py-2">{t('users.name')}</th>
                <th className="px-3 py-2">{t('users.role')}</th>
                <th className="px-3 py-2" title={t('users.accountingHint')}>
                  {t('users.accounting')}
                </th>
              </tr>
            </thead>
            <tbody>
              {users.data.map((u) => (
                <tr key={u.id} className="border-t border-slate-100">
                  <td className="px-3 py-2">{u.email}</td>
                  <td className="px-3 py-2">{u.full_name ?? t('app.none')}</td>
                  <td className="px-3 py-2">
                    <Select
                      aria-label={t('users.role')}
                      value={u.role}
                      onChange={(e) => updateRole.mutate({ id: u.id, role: e.target.value as AppRole })}
                    >
                      {APP_ROLES.map((r) => (
                        <option key={r} value={r}>
                          {t(`enums.role.${r}`)}
                        </option>
                      ))}
                    </Select>
                  </td>
                  <td className="px-3 py-2">
                    {u.role === 'admin' ? (
                      <span className="text-xs text-slate-500">{t('users.accountingAlways')}</span>
                    ) : (
                      <Checkbox
                        label={t('users.accountingLabel')}
                        checked={!!u.can_manage_accounting}
                        disabled={u.role === 'pending'}
                        onChange={(e) => updateRole.mutate({ id: u.id, can_manage_accounting: e.target.checked })}
                      />
                    )}
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}
    </section>
  )
}
