import { keepPreviousData, useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { useState, type FormEvent } from 'react'
import { useTranslation } from 'react-i18next'
import { Link, useLocation, useNavigate, useSearchParams } from 'react-router'
import { Alert, Badge, Button, Card, Checkbox, Field, Input, PageHeader, Select, Table, Td, Textarea, Toolbar } from '@/components/ui'
import { searchTerm, useFormatters } from '@/lib/format'
import { DuplicateWarning } from '@/components/DuplicateWarning'
import { trySendWelcomeEmail, type WelcomeOutcome } from '@/lib/email'
import { Pagination, usePagination } from '@/lib/pagination'
import { supabase } from '@/lib/supabase'
import { useDebounced } from '@/lib/useDebounced'
import { CHANNELS, CONTACT_STATUSES, type Channel, type Contact } from '@/lib/types'

export function ContactsPage() {
  const { t } = useTranslation()
  const fmt = useFormatters()
  const queryClient = useQueryClient()
  const [params, setParams] = useSearchParams()
  const [search, setSearch] = useState('')
  const [status, setStatus] = useState(params.get('status') ?? '')
  const [converting, setConverting] = useState<Contact | null>(null)
  const navigate = useNavigate()
  const location = useLocation()
  const [notice, setNotice] = useState<string | null>(
    (location.state as { deleted?: boolean } | null)?.deleted
      ? t('contacts.deleted')
      : (location.state as { erased?: boolean } | null)?.erased
        ? t('gdpr.erased')
        : null,
  )
  const pager = usePagination()
  const term = useDebounced(searchTerm(search))
  const showForm = params.get('new') === '1'
  const setShowForm = (show: boolean) =>
    setParams((p) => {
      if (show) p.set('new', '1')
      else p.delete('new')
      return p
    })

  const contacts = useQuery({
    queryKey: ['contacts', term, status, pager.page, pager.pageSize],
    placeholderData: keepPreviousData,
    queryFn: async () => {
      let q = supabase
        .from('contacts')
        .select('id, contact_number, contacted_on, full_name, email, phone, entry_channel, status, member_id', {
          count: 'exact',
        })
      if (term) {
        q = /^\d+$/.test(term)
          ? q.or(`contact_number.eq.${term},phone.ilike.%${term}%`)
          : q.or(`full_name.ilike.%${term}%,email.ilike.%${term}%,phone.ilike.%${term}%`)
      }
      if (status === 'open') q = q.in('status', ['pending', 'contacted'])
      else if (status) q = q.eq('status', status)
      const { data, error, count } = await q.order('contact_number', { ascending: false }).range(...pager.range)
      if (error) throw error
      return { rows: data as Contact[], total: count ?? 0 }
    },
  })

  return (
    <section className="flex flex-col gap-3">
      <PageHeader title={t('contacts.title')} actions={<Button onClick={() => setShowForm(!showForm)}>+ {t('contacts.new')}</Button>} />

      {notice && <Alert tone="success">{notice}</Alert>}
      {showForm && (
        <NewContactForm
          onCancel={() => setShowForm(false)}
          onDone={() => {
            setShowForm(false)
            void queryClient.invalidateQueries({ queryKey: ['contacts'] })
          }}
        />
      )}
      {converting && (
        <ConvertForm
          contact={converting}
          onCancel={() => setConverting(null)}
          onDone={({ number, welcome }) => {
            setConverting(null)
            setNotice(
              [
                t('contacts.converted', { number }),
                welcome?.status === 'sent' && t('welcome.sentAfterCreate'),
                welcome?.status === 'captured' && t('welcome.capturedAfterCreate'),
                welcome?.status === 'failed' && t('welcome.failedAfterCreate', { message: welcome.message }),
              ]
                .filter(Boolean)
                .join(' '),
            )
            void queryClient.invalidateQueries({ queryKey: ['contacts'] })
            void queryClient.invalidateQueries({ queryKey: ['members'] })
          }}
        />
      )}

      <Toolbar>
        <Input
          type="search"
          className="w-72"
          placeholder={t('contacts.search')}
          aria-label={t('contacts.search')}
          value={search}
          onChange={(e) => {
            setSearch(e.target.value)
            pager.resetPage()
          }}
        />
        <Select
          aria-label={t('contacts.status')}
          value={status}
          onChange={(e) => {
            setStatus(e.target.value)
            pager.resetPage()
          }}
        >
          <option value="">{t('filters.allStatuses')}</option>
          <option value="open">{t('contacts.open')}</option>
          {CONTACT_STATUSES.map((s) => (
            <option key={s} value={s}>
              {t(`enums.contactStatus.${s}`)}
            </option>
          ))}
        </Select>
      </Toolbar>

      {contacts.error && <Alert tone="error">{t('app.error', { message: contacts.error.message })}</Alert>}
      {contacts.isLoading && <p className="text-xs">{t('app.loading')}</p>}
      {contacts.data && (
        <>
          {contacts.data.rows.length === 0 ? (
            <p className="text-xs text-slate-600">{t('contacts.empty')}</p>
          ) : (
            <Table
              columns={[
                t('contacts.number'),
                t('contacts.date'),
                t('contacts.name'),
                t('contacts.email'),
                t('contacts.phone'),
                t('contacts.channel'),
                t('contacts.status'),
                '',
              ]}
            >
              {contacts.data.rows.map((c) => (
                <tr key={c.id} className="cursor-pointer hover:bg-slate-50" onClick={() => navigate(`/contacts/${c.id}`)}>
                  <Td className="tabular-nums">{c.contact_number}</Td>
                  <Td>{fmt.date(c.contacted_on)}</Td>
                  <Td className="font-medium">
                    <Link to={`/contacts/${c.id}`} className="hover:underline" onClick={(e) => e.stopPropagation()}>
                      {c.full_name}
                    </Link>
                  </Td>
                  <Td>{c.email ?? '—'}</Td>
                  <Td className="whitespace-nowrap">{c.phone ?? '—'}</Td>
                  <Td>{t(`enums.channel.${c.entry_channel}`)}</Td>
                  <Td>
                    {c.member_id ? (
                      <Link
                        to={`/members/${c.member_id}`}
                        className="text-brand hover:underline"
                        onClick={(e) => e.stopPropagation()}
                      >
                        {t('enums.contactStatus.converted')}
                      </Link>
                    ) : (
                      <Badge>{t(`enums.contactStatus.${c.status}`)}</Badge>
                    )}
                  </Td>
                  <Td className="text-right">
                    {!c.member_id && c.status !== 'discarded' && (
                      <Button
                        variant="secondary"
                        onClick={(e) => {
                          e.stopPropagation()
                          setConverting(c)
                        }}
                      >
                        {t('contacts.convert')}
                      </Button>
                    )}
                  </Td>
                </tr>
              ))}
            </Table>
          )}
          <Pagination
            page={pager.page}
            pageSize={pager.pageSize}
            total={contacts.data.total}
            onPageChange={pager.setPage}
            onPageSizeChange={pager.setPageSize}
          />
        </>
      )}
    </section>
  )
}

function NewContactForm({ onDone, onCancel }: { onDone: () => void; onCancel: () => void }) {
  const { t } = useTranslation()
  const [form, setForm] = useState({
    full_name: '',
    email: '',
    phone: '',
    entry_channel: 'web' as Channel,
    message: '',
    consent: false,
  })
  const mutation = useMutation({
    mutationFn: async () => {
      const { data, error } = await supabase
        .from('contacts')
        .insert({
          full_name: form.full_name,
          email: form.email || null,
          phone: form.phone || null,
          entry_channel: form.entry_channel,
          gdpr_consent_at: form.consent ? new Date().toISOString() : null,
        })
        .select('id')
        .single()
      if (error) throw error
      if (form.message) {
        const { error: privateError } = await supabase
          .from('contact_private')
          .insert({ contact_id: data.id, message: form.message })
        if (privateError) throw privateError
      }
    },
    onSuccess: onDone,
  })

  function submit(e: FormEvent) {
    e.preventDefault()
    mutation.mutate()
  }

  return (
    <Card title={t('contacts.new')}>
      <form className="grid gap-2 sm:grid-cols-4" onSubmit={submit}>
        <Field label={t('contacts.name')} className="sm:col-span-2">
          <Input required value={form.full_name} onChange={(e) => setForm({ ...form, full_name: e.target.value })} />
        </Field>
        <Field label={t('contacts.channel')}>
          <Select value={form.entry_channel} onChange={(e) => setForm({ ...form, entry_channel: e.target.value as Channel })}>
            {CHANNELS.map((c) => (
              <option key={c} value={c}>
                {t(`enums.channel.${c}`)}
              </option>
            ))}
          </Select>
        </Field>
        <div />
        <Field label={t('contacts.email')} className="sm:col-span-2">
          <Input type="email" value={form.email} onChange={(e) => setForm({ ...form, email: e.target.value })} />
        </Field>
        <Field label={t('contacts.phone')}>
          <Input type="tel" value={form.phone} onChange={(e) => setForm({ ...form, phone: e.target.value })} />
        </Field>
        <div />
        <div className="sm:col-span-4">
          <DuplicateWarning name={form.full_name} email={form.email} phone={form.phone} />
        </div>
        <Field label={t('contacts.message')} hint={t('common.privateHint')} className="sm:col-span-4">
          <Textarea value={form.message} onChange={(e) => setForm({ ...form, message: e.target.value })} />
        </Field>
        <div className="sm:col-span-4">
          <Checkbox
            label={t('common.gdprConsent')}
            checked={form.consent}
            onChange={(e) => setForm({ ...form, consent: e.target.checked })}
          />
        </div>
        {mutation.error && (
          <div className="sm:col-span-4">
            <Alert tone="error">{t('app.error', { message: mutation.error.message })}</Alert>
          </div>
        )}
        <div className="flex gap-1.5 sm:col-span-4">
          <Button type="submit" disabled={mutation.isPending}>
            {t('app.save')}
          </Button>
          <Button variant="secondary" onClick={onCancel}>
            {t('app.cancel')}
          </Button>
        </div>
      </form>
    </Card>
  )
}

function ConvertForm({
  contact,
  onCancel,
  onDone,
}: {
  contact: Contact
  onCancel: () => void
  onDone: (result: { number: number; welcome: WelcomeOutcome | null }) => void
}) {
  const { t } = useTranslation()
  const [firstName, ...rest] = contact.full_name.split(' ')
  const [first, setFirst] = useState(firstName ?? '')
  const [last, setLast] = useState(rest.join(' '))
  const [sendWelcome, setSendWelcome] = useState(true)
  const { i18n } = useTranslation()
  const mutation = useMutation({
    mutationFn: async () => {
      const { data, error } = await supabase.rpc('convert_contact_to_member', {
        p_contact_id: contact.id,
        p_first_name: first,
        p_last_name: last,
      })
      if (error) throw error
      const created = data as { id: string; member_number: number }
      const welcome =
        sendWelcome && contact.email ? await trySendWelcomeEmail(created.id, i18n.resolvedLanguage ?? 'en') : null
      return { number: created.member_number, welcome }
    },
    onSuccess: onDone,
  })

  return (
    <Card title={t('contacts.convertTitle', { name: contact.full_name })} className="border-brand">
      <form
        className="grid gap-2 sm:grid-cols-4"
        onSubmit={(e) => {
          e.preventDefault()
          mutation.mutate()
        }}
      >
        <Field label={t('members.firstName')}>
          <Input required value={first} onChange={(e) => setFirst(e.target.value)} />
        </Field>
        <Field label={t('members.lastName')} className="sm:col-span-2">
          <Input required value={last} onChange={(e) => setLast(e.target.value)} />
        </Field>
        <div className="sm:col-span-4">
          <DuplicateWarning
            name={`${first} ${last}`}
            email={contact.email}
            phone={contact.phone}
            excludeContactId={contact.id}
          />
        </div>
        <div className="sm:col-span-4">
          <Checkbox
            label={contact.email ? t('welcome.sendOnCreate') : t('welcome.noEmail')}
            checked={sendWelcome && !!contact.email}
            disabled={!contact.email}
            onChange={(e) => setSendWelcome(e.target.checked)}
          />
        </div>
        {mutation.error && (
          <div className="sm:col-span-4">
            <Alert tone="error">{t('app.error', { message: mutation.error.message })}</Alert>
          </div>
        )}
        <div className="flex gap-1.5 sm:col-span-4">
          <Button type="submit" disabled={mutation.isPending}>
            {t('contacts.convert')}
          </Button>
          <Button variant="secondary" onClick={onCancel}>
            {t('app.cancel')}
          </Button>
        </div>
      </form>
    </Card>
  )
}
