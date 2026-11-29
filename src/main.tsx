import { QueryClient, QueryClientProvider } from '@tanstack/react-query'
import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import { BrowserRouter } from 'react-router'
import App from './App'
import { GuidedTourProvider } from './components/GuidedTour'
import { AuthProvider } from './lib/auth'
import { applyBrandTheme } from './lib/brand'
import './lib/i18n'
import './index.css'

applyBrandTheme()
const queryClient = new QueryClient()

createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <QueryClientProvider client={queryClient}>
      <BrowserRouter>
        <AuthProvider>
          <GuidedTourProvider>
            <App />
          </GuidedTourProvider>
        </AuthProvider>
      </BrowserRouter>
    </QueryClientProvider>
  </StrictMode>,
)
