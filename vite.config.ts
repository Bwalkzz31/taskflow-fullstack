import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

export default defineConfig({
  plugins: [react()],
  server: {
    port: 5173,
    // Proxy API requests to the backend during development.
    // Think of this as a concierge at the frontend hotel who forwards
    // any /api/* request to the backend building next door,
    // so the browser never has to know two servers exist.
    proxy: {
      '/api': {
        target: 'http://localhost:3001',
        changeOrigin: true,
      },
    },
  },
})
