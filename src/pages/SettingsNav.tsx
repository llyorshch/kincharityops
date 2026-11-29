import { NavLink } from 'react-router'
import { useTranslation } from 'react-i18next'

const linkClass = ({ isActive }: { isActive: boolean }) =>
  `border-b-2 px-2 py-1 text-xs font-medium ${isActive ? 'border-brand text-brand' : 'border-transparent text-slate-600 hover:text-slate-900'}`

/** Tabs shared by the administration catalog pages. */
export function SettingsNav() {
  const { t } = useTranslation()
  const links = [
    { to: '/settings/association', label: t('catalogs.tabs.association') },
    { to: '/settings/tags', label: t('catalogs.tabs.tags') },
    { to: '/settings/regions', label: t('catalogs.tabs.regions') },
    { to: '/settings/special-zones', label: t('catalogs.tabs.specialZones') },
    { to: '/settings/referral-bodies', label: t('catalogs.tabs.referralBodies') },
    { to: '/settings/privacy', label: t('catalogs.tabs.privacy') },
    { to: '/settings/audit', label: t('catalogs.tabs.audit') },
  ]
  return (
    <nav className="flex flex-wrap gap-1 border-b border-slate-200" aria-label={t('nav.settings')}>
      {links.map((l) => (
        <NavLink key={l.to} to={l.to} className={linkClass}>
          {l.label}
        </NavLink>
      ))}
    </nav>
  )
}
