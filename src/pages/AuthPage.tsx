import { useState, type FormEvent } from 'react'
import { useTranslation } from 'react-i18next'
import { Footer } from '@/components/Footer'
import { LanguageSwitcher } from '@/components/LanguageSwitcher'
import { Alert, Button, Field, Input } from '@/components/ui'
import { useAssociation } from '@/lib/association'
import { brand } from '@/lib/brand'
import { supabase } from '@/lib/supabase'

type Mode = 'signIn' | 'signUp' | 'reset'

export function AuthPage() {
  const { t } = useTranslation()
  const [mode, setMode] = useState<Mode>('signIn')
  const association = useAssociation()
  const [email, setEmail] = useState('')
  const [password, setPassword] = useState('')
  const [fullName, setFullName] = useState('')
  const [busy, setBusy] = useState(false)
  const [error, setError] = useState<string | null>(null)
  const [notice, setNotice] = useState<string | null>(null)

  const redirectTo = `${window.location.origin}/`

  async function submit(e: FormEvent) {
    e.preventDefault()
    setBusy(true)
    setError(null)
    setNotice(null)
    try {
      if (mode === 'signIn') {
        const { error } = await supabase.auth.signInWithPassword({ email, password })
        if (error) throw error
      } else if (mode === 'signUp') {
        const { error } = await supabase.auth.signUp({
          email,
          password,
          options: { emailRedirectTo: redirectTo, data: { full_name: fullName } },
        })
        if (error) throw error
        setNotice(t('auth.checkEmail'))
      } else {
        const { error } = await supabase.auth.resetPasswordForEmail(email, { redirectTo: `${redirectTo}reset-password` })
        if (error) throw error
        setNotice(t('auth.resetEmailSent'))
      }
    } catch (err) {
      setError((err as Error).message)
    } finally {
      setBusy(false)
    }
  }

  async function oauth(provider: 'google' | 'azure') {
    setError(null)
    const { error } = await supabase.auth.signInWithOAuth({
      provider,
      options: { redirectTo, scopes: provider === 'azure' ? 'email' : undefined },
    })
    if (error) setError(error.message)
  }

  const title = { signIn: t('auth.signInTitle'), signUp: t('auth.signUpTitle'), reset: t('auth.resetTitle') }[mode]
  const showOAuth = mode !== 'reset' && (brand.authProviders.google || brand.authProviders.microsoft)

  return (
    <div className="flex min-h-screen flex-col">
      <div className="flex justify-end p-4">
        <LanguageSwitcher />
      </div>
      <main className="mx-auto flex w-full max-w-sm flex-1 flex-col justify-center gap-6 px-4">
        <div className="flex flex-col items-center gap-3 text-center">
          <img src={association.logoUrl} alt="" className="h-16 w-16 object-contain" />
          <p className="text-lg font-semibold">{association.shortName}</p>
          <h1 className="text-2xl font-bold">{title}</h1>
        </div>

        {error && <Alert tone="error">{error}</Alert>}
        {notice && <Alert tone="success">{notice}</Alert>}

        {brand.authProviders.email && (
          <form className="flex flex-col gap-4" onSubmit={(e) => void submit(e)}>
            {mode === 'signUp' && (
              <Field label={t('auth.fullName')}>
                <Input required autoComplete="name" value={fullName} onChange={(e) => setFullName(e.target.value)} />
              </Field>
            )}
            <Field label={t('auth.email')}>
              <Input type="email" required autoComplete="email" value={email} onChange={(e) => setEmail(e.target.value)} />
            </Field>
            {mode !== 'reset' && (
              <Field label={t('auth.password')}>
                <Input
                  type="password"
                  required
                  minLength={8}
                  autoComplete={mode === 'signUp' ? 'new-password' : 'current-password'}
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                />
              </Field>
            )}
            <Button type="submit" disabled={busy}>
              {{ signIn: t('auth.signIn'), signUp: t('auth.signUp'), reset: t('auth.sendResetLink') }[mode]}
            </Button>
          </form>
        )}

        {showOAuth && (
          <div className="flex flex-col gap-3">
            {brand.authProviders.email && (
              <div className="flex items-center gap-3 text-xs text-slate-500">
                <span className="h-px flex-1 bg-slate-200" />
                {t('auth.or')}
                <span className="h-px flex-1 bg-slate-200" />
              </div>
            )}
            {brand.authProviders.google && (
              <Button variant="secondary" onClick={() => void oauth('google')}>
                {t('auth.continueWithGoogle')}
              </Button>
            )}
            {brand.authProviders.microsoft && (
              <Button variant="secondary" onClick={() => void oauth('azure')}>
                {t('auth.continueWithMicrosoft')}
              </Button>
            )}
          </div>
        )}

        {brand.authProviders.email && (
          <div className="flex flex-col items-center gap-2 text-sm">
            {mode === 'signIn' && (
              <>
                <button type="button" className="text-brand hover:underline" onClick={() => setMode('reset')}>
                  {t('auth.forgotPassword')}
                </button>
                <button type="button" className="text-brand hover:underline" onClick={() => setMode('signUp')}>
                  {t('auth.noAccount')}
                </button>
              </>
            )}
            {mode !== 'signIn' && (
              <button type="button" className="text-brand hover:underline" onClick={() => setMode('signIn')}>
                {mode === 'signUp' ? t('auth.haveAccount') : t('auth.backToSignIn')}
              </button>
            )}
          </div>
        )}
      </main>
      <Footer />
    </div>
  )
}
