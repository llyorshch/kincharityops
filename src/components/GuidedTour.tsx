import { driver, type DriveStep } from 'driver.js'
import 'driver.js/dist/driver.css'
import { createContext, useCallback, useContext, useEffect, useRef, type ReactNode } from 'react'
import { useTranslation } from 'react-i18next'
import { useLocation, useNavigate } from 'react-router'
import { useAssociation } from '@/lib/association'
import { useAuth } from '@/lib/auth'
import { supabase } from '@/lib/supabase'
import { hasRole } from '@/lib/types'

const TourContext = createContext<{ start: () => void }>({ start: () => {} })

// eslint-disable-next-line react-refresh/only-export-components
export const useGuidedTour = () => useContext(TourContext)

/**
 * First-login guided tour of the main features. It starts automatically the first time an approved
 * user enters the app (profiles.onboarding_completed_at is null) and can be replayed from the header.
 */
export function GuidedTourProvider({ children }: { children: ReactNode }) {
  const { t } = useTranslation()
  const { profile, refreshProfile } = useAuth()
  const association = useAssociation()
  const navigate = useNavigate()
  const location = useLocation()
  const autoStarted = useRef(false)

  const markCompleted = useCallback(async () => {
    if (!profile || profile.onboarding_completed_at) return
    await supabase.from('profiles').update({ onboarding_completed_at: new Date().toISOString() }).eq('id', profile.id)
    await refreshProfile()
  }, [profile, refreshProfile])

  const start = useCallback(() => {
    const isAdmin = hasRole(profile?.role, 'admin')
    const step = (element: string | undefined, key: string, values?: Record<string, string>): DriveStep => ({
      element: element ? `[data-tour="${element}"]` : undefined,
      popover: { title: t(`tour.${key}.title`, values ?? {}), description: t(`tour.${key}.body`, values ?? {}) },
    })
    const steps: DriveStep[] = [
      step(undefined, 'welcome', { name: association.shortName }),
      step('nav-dashboard', 'dashboard'),
      step('dashboard-actions', 'quickActions'),
      step('nav-contacts', 'contacts'),
      step('nav-members', 'members'),
      step('nav-fees', 'fees'),
      step('nav-assistance', 'assistance'),
      step('nav-knowledge', 'knowledge'),
      step('nav-reports', 'reports'),
      ...(hasRole(profile?.role, 'restricted') ? [step('nav-privacy-requests', 'privacyRequests')] : []),
      ...(isAdmin ? [step('nav-settings', 'settings'), step('nav-users', 'users')] : []),
      step('language', 'language'),
      step('help', 'help'),
    ]

    const tour = driver({
      steps,
      showProgress: true,
      allowClose: true,
      // Clicking outside does nothing: close with the X or Escape, to avoid closing it by accident.
      overlayClickBehavior: () => {},
      overlayOpacity: 0.45,
      stagePadding: 4,
      popoverClass: 'kco-tour',
      progressText: t('tour.progress'),
      nextBtnText: t('tour.next'),
      prevBtnText: t('tour.previous'),
      doneBtnText: t('tour.done'),
      onDestroyed: () => void markCompleted(),
    })
    if (location.pathname !== '/') {
      navigate('/')
      // Wait for the dashboard to render its targets.
      setTimeout(() => tour.drive(), 300)
    } else {
      tour.drive()
    }
  }, [association.shortName, location.pathname, markCompleted, navigate, profile?.role, t])

  // Keep the latest `start` so the delayed auto-start is not cancelled by re-renders.
  const startRef = useRef(start)
  useEffect(() => {
    startRef.current = start
  }, [start])

  useEffect(() => {
    if (autoStarted.current || !profile || profile.onboarding_completed_at || !hasRole(profile.role, 'general')) return
    autoStarted.current = true
    setTimeout(() => startRef.current(), 600)
  }, [profile])

  return <TourContext.Provider value={{ start }}>{children}</TourContext.Provider>
}
