# Architecture

_Verified 2026-12-08 by reading src/main.jsx, src/core.jsx, src/data.js, index.html, package.json, .github/workflows/check.yml._

## Layout

```
index.html            loads vendor/nepali-date-converter.umd.js (window.NepaliDate), then src/main.jsx
src/main.jsx          imports every feature module, runs runLater(), boot(), renders <Shell/>; exposes S and helpers on window for check.cjs
src/core.jsx          shared runtime: state S, registries, render/paint, navigation, toast, shared UI bits (appBar, btn, heading)
src/app.jsx           Shell, role tabs, review panels (Full flow / Empty / Edge cases), onboarding + sign-in screens, boot/start/jumpTo
src/data.js           the hospital's data, one copy for every app: TODAY (fixed Fri Aug 28 2026), doctors, departments, arrivals, fees
src/booking|care|health|ask|meds|more.jsx   patient app areas
src/doctor.jsx        doctor's phone app (Dr. Priya Sharma)
src/desk.jsx          Doctor Dashboard, the doctor's 1440 px desktop app (master-detail)
src/staff.jsx         hospital web app by role: administrator, front desk (Reception), HR
src/styles.css        all styles (tokens at top)
public/assets/        ~190 icons, avatars and images; public/vendor/ the date converter
check.cjs             Playwright click-through of every flow (~640 "ok" assertions)
FIXES.md              every usability finding → change, status, decisions, check.cjs history
demo/clinica-demo.mp4 60 s narrated product demo
```

Each feature file's header comment names its Figma section (file zw3saW6ot26E6gWH20K3ux).

## How it runs

- No router library. `core.jsx` keeps registries that feature modules fill on import: `SCREENS` (screen → JSX), `ACTIONS` (`data-act="name:arg"` → handler), `OVERLAY` (sheets), `mount` (post-render behaviour), `FLOW` (panel captions, one per Figma frame).
- One mutable state object `S` (`fresh()` / `reset()`); `render()` clears timers and repaints synchronously via `flushSync`, so code after it can read the new DOM.
- `go(screen)` / `back()` navigate. Cross-module setup is registered with `later()` and run once by `runLater()` in `main.jsx`.
- All counts (dashboard, departments, Reception) come from the single arrivals list in `data.js`, so screens always agree.
- Language: patient app English or Nepali; staff apps stay English. Dates: AD everywhere, BS on date of birth.

## Verify

```sh
npm run dev          # http://localhost:5173
npm run check        # needs the dev server; or URL=http://localhost:4173 after build + vite preview
npm run build        # dist/
```
Pass = every line "ok", exit 0, `page errors: []`. CI (`.github/workflows/check.yml`) runs build + check against `vite preview` on every PR and push to main.

## Deploy

Vercel project "clinica", production alias https://clinica-green-beta.vercel.app (`.vercel/` is git-ignored). Connected to the GitHub repo on 2026-12-08: pushes to `main` deploy production, PR branches get previews. Before that, deploys were manual (`vercel deploy --prod`). No backend, no database, no auth, no APIs, no external integrations at runtime.
