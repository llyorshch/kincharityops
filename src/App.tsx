import { Navigate, Route, Routes } from 'react-router'
import { useTranslation } from 'react-i18next'
import { Layout } from '@/components/Layout'
import { useAuth } from '@/lib/auth'
import { hasRole } from '@/lib/types'
import { AssistancePage } from '@/pages/AssistancePage'
import { AssistanceRecordPage } from '@/pages/AssistanceRecordPage'
import { AssociationSettingsPage } from '@/pages/AssociationSettingsPage'
import { AuditLogPage } from '@/pages/AuditLogPage'
import { AuthPage } from '@/pages/AuthPage'
import { CatalogPage, REFERRAL_BODIES_CATALOG, REGIONS_CATALOG, SPECIAL_ZONES_CATALOG } from '@/pages/CatalogPage'
import { ContactPage } from '@/pages/ContactPage'
import { ContactsPage } from '@/pages/ContactsPage'
import { DashboardPage } from '@/pages/DashboardPage'
import { DuplicatesPage } from '@/pages/DuplicatesPage'
import { FeesPage } from '@/pages/FeesPage'
import { GdprRequestsPage } from '@/pages/GdprRequestsPage'
import { KnowledgePage } from '@/pages/KnowledgePage'
import { MemberPage } from '@/pages/MemberPage'
import { MembersPage } from '@/pages/MembersPage'
import { OrganizationPage } from '@/pages/OrganizationPage'
import { PendingApprovalPage } from '@/pages/PendingApprovalPage'
import { PrivacyPage } from '@/pages/PrivacyPage'
import { PrivacySettingsPage } from '@/pages/PrivacySettingsPage'
import { ReportsPage } from '@/pages/ReportsPage'
import { ResetPasswordPage } from '@/pages/ResetPasswordPage'
import { TagsPage } from '@/pages/TagsPage'
import { UsersPage } from '@/pages/UsersPage'

export default function App() {
  const { t } = useTranslation()
  const { session, profile, loading } = useAuth()

  if (loading) return <p className="p-8 text-sm">{t('app.loading')}</p>

  return (
    <Routes>
      <Route path="/reset-password" element={<ResetPasswordPage />} />
      <Route path="/privacy" element={<PrivacyPage />} />
      {!session ? (
        <Route path="*" element={<AuthPage />} />
      ) : !hasRole(profile?.role, 'general') ? (
        <Route path="*" element={profile ? <PendingApprovalPage /> : <p className="p-8 text-sm">{t('app.loading')}</p>} />
      ) : (
        <Route element={<Layout />}>
          <Route index element={<DashboardPage />} />
          <Route path="/contacts" element={<ContactsPage />} />
          <Route path="/contacts/:id" element={<ContactPage />} />
          <Route path="/reports" element={<ReportsPage />} />
          <Route path="/members" element={<MembersPage />} />
          <Route path="/members/duplicates" element={<DuplicatesPage />} />
          <Route path="/fees" element={<FeesPage />} />
          {hasRole(profile?.role, 'restricted') && <Route path="/privacy-requests" element={<GdprRequestsPage />} />}
          <Route path="/members/new" element={<MemberPage key="new" />} />
          <Route path="/members/:id" element={<MemberPage />} />
          <Route path="/assistance" element={<AssistancePage />} />
          <Route path="/assistance/new" element={<AssistanceRecordPage key="new" />} />
          <Route path="/assistance/:id" element={<AssistanceRecordPage />} />
          <Route path="/knowledge" element={<KnowledgePage />} />
          <Route path="/knowledge/new" element={<OrganizationPage key="new" />} />
          <Route path="/knowledge/:id" element={<OrganizationPage />} />
          {hasRole(profile?.role, 'admin') && <Route path="/users" element={<UsersPage />} />}
          {hasRole(profile?.role, 'admin') && (
            <>
              <Route path="/settings" element={<Navigate to="/settings/association" replace />} />
              <Route path="/settings/association" element={<AssociationSettingsPage />} />
              <Route path="/settings/tags" element={<TagsPage />} />
              <Route path="/settings/privacy" element={<PrivacySettingsPage />} />
              <Route path="/settings/audit" element={<AuditLogPage />} />
              <Route path="/settings/regions" element={<CatalogPage key="regions" config={REGIONS_CATALOG} />} />
              <Route path="/settings/special-zones" element={<CatalogPage key="zones" config={SPECIAL_ZONES_CATALOG} />} />
              <Route
                path="/settings/referral-bodies"
                element={<CatalogPage key="referrals" config={REFERRAL_BODIES_CATALOG} />}
              />
            </>
          )}
          <Route path="*" element={<Navigate to="/" replace />} />
        </Route>
      )}
    </Routes>
  )
}
