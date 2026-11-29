import { NavLink, Outlet } from 'react-router'
import { useTranslation } from 'react-i18next'
import { useAuth } from '@/lib/auth'
import { useAssociation } from '@/lib/association'
import { supabase } from '@/lib/supabase'
import { hasRole } from '@/lib/types'
import { Footer } from './Footer'
import { useGuidedTour } from './GuidedTour'
import { LanguageSwitcher } from './LanguageSwitcher'

const linkClass = ({ isActive }: { isActive: boolean }) =>
  `rounded-md px-2.5 py-1 text-xs font-medium ${isActive ? 'bg-brand text-brand-foreground' : 'text-slate-700 hover:bg-slate-100'}`

export function Layout() {
  const { t } = useTranslation()
  const { profile } = useAuth()
  const association = useAssociation()
  const tour = useGuidedTour()

  const links = [
    { to: '/', label: t('nav.dashboard'), end: true, tour: 'nav-dashboard' },
    { to: '/contacts', label: t('nav.contacts'), tour: 'nav-contacts' },
    { to: '/members', label: t('nav.members'), tour: 'nav-members' },
    { to: '/fees', label: t('nav.fees'), tour: 'nav-fees' },
    { to: '/assistance', label: t('nav.assistance'), tour: 'nav-assistance' },
    { to: '/knowledge', label: t('nav.knowledge'), tour: 'nav-knowledge' },
    { to: '/reports', label: t('nav.reports'), tour: 'nav-reports' },
    ...(hasRole(profile?.role, 'restricted')
      ? [{ to: '/privacy-requests', label: t('nav.privacyRequests'), tour: 'nav-privacy-requests' }]
      : []),
    ...(hasRole(profile?.role, 'admin')
      ? [
          { to: '/settings', label: t('nav.settings'), tour: 'nav-settings' },
          { to: '/users', label: t('nav.users'), tour: 'nav-users' },
        ]
      : []),
  ]

  return (
    <div className="flex min-h-screen flex-col">
      <header className="border-t-[3px] border-b border-t-brand-accent border-b-slate-200 bg-white">
        <div className="mx-auto flex max-w-7xl flex-wrap items-center gap-3 px-4 py-1.5">
          <NavLink to="/" className="flex items-center gap-2">
            <img src={association.logoUrl} alt="" className="h-7 w-7 object-contain" />
            <span className="text-sm font-semibold">{association.shortName}</span>
          </NavLink>
          <nav className="flex flex-wrap gap-0.5" aria-label="Main">
            {links.map((l) => (
              <NavLink key={l.to} to={l.to} end={l.end} className={linkClass} data-tour={l.tour}>
                {l.label}
              </NavLink>
            ))}
          </nav>
          <div className="ml-auto flex items-center gap-2">
            <span data-tour="language">
              <LanguageSwitcher />
            </span>
            <button
              type="button"
              data-tour="help"
              title={t('tour.replay')}
              aria-label={t('tour.replay')}
              className="flex h-6 w-6 items-center justify-center rounded-full border border-slate-300 text-xs font-semibold text-slate-600 hover:bg-slate-100"
              onClick={tour.start}
            >
              ?
            </button>
            <span className="hidden text-xs text-slate-600 sm:inline">
              {profile?.full_name ?? profile?.email} · {profile && t(`enums.role.${profile.role}`)}
            </span>
            <button
              type="button"
              className="rounded-md border border-slate-300 px-2 py-0.5 text-xs hover:bg-slate-100"
              onClick={() => void supabase.auth.signOut()}
            >
              {t('nav.signOut')}
            </button>
          </div>
        </div>
      </header>
      <main className="mx-auto w-full max-w-7xl flex-1 px-4 py-4">
        <Outlet />
      </main>
      <Footer />
    </div>
  )
}
