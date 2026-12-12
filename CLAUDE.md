# Project instructions

ATVNCG2026 is a standalone React/JSX + Vite + JavaScript + Supabase app; Node 22. Keep the existing Vietnamese routes, public content, original CSS/assets and mobile responsiveness. Maintain models/controllers/repositories/services/views separation. Do not place business data in JSX; use repositories and the normalized catalog. Offline mode is read-only. Never ship a service-role key or hardcoded credentials. All mutations must be authorized by database RLS, never a UI-only check. Admin must not appear in public navigation. Do not share the ThomPlayground database. Run npm test and npm run build after changes; verify public and admin routes, real Supabase RLS and storage, and visual/mobile behavior before declaring parity. See README.md for setup and current test limits.

## Gai Con’s Area
Preserve the 12 existing catalogue tables. The new library has independent `gai_area_entries` table, per-section JSON snapshots under `public/gai-area/data`, optimized images and a dedicated RLS-protected admin. Never reimport or overwrite user edits silently. Read docs/GAI_AREA.md before editing this module.
