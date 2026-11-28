// Dev-only Vite config used by scripts/dev-up.sh (TODO.md NEW-109). Not the project's vite.config (BUG-01):
// it lives here because `vite.config.js` is git-ignored. Proxies the SPA's `/server/index.php` calls to `php -S`.
import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'
import tailwindcss from '@tailwindcss/vite'

const API = process.env.JOBHOT_API ?? 'http://127.0.0.1:8081'

export default defineConfig({
  root: process.cwd(),
  plugins: [react(), tailwindcss()],
  server: { proxy: { '/server': { target: API, changeOrigin: true, rewrite: (p) => p.replace(/^\/server/, '') } } },
})
