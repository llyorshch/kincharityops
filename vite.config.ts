/// <reference types="vitest/config" />
import { resolve } from 'node:path'
import tailwindcss from '@tailwindcss/vite'
import react from '@vitejs/plugin-react'
import { defineConfig } from 'vite'

// The instance (branding + configuration) is chosen at build time.
// Real instances live outside this public repository; the fictitious demo is the default.
const instanceDir = resolve(process.env.INSTANCE_DIR ?? resolve(import.meta.dirname, 'instances/demo'))

// https://vite.dev/config/
export default defineConfig({
  plugins: [react(), tailwindcss()],
  resolve: {
    alias: {
      '@': resolve(import.meta.dirname, 'src'),
      '@instance': instanceDir,
    },
  },
  server: {
    host: '127.0.0.1',
    port: 5173,
    fs: { allow: [import.meta.dirname, instanceDir] },
  },
  test: {
    environment: 'jsdom',
    setupFiles: ['./src/test/setup.ts'],
    include: ['src/**/*.test.{ts,tsx}', 'scripts/**/*.test.ts', 'supabase/functions/**/*.test.ts'],
  },
})
