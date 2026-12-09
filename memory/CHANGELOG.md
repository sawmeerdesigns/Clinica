# Changelog

Newest first. Meaningful changes only; per-finding detail is in `../FIXES.md`. Entries before 2026-12-08 are reconstructed from merged PRs (`gh pr list --state all`), not from session reports.

## 2026-12-10
- **Field test 2 fixes** (FT14–FT20): compare explains itself; doctor queue "With you" and ordered; mobile text buttons; HR leave history spaced; email prefilled on Add; Edit on doctor and department pages. Check 714 ok. Uncommitted, awaiting the user.

## 2026-12-09
- **Field test 1 fixes** (FT01–FT13, FIXES.md): wallet asks on Review before booking; red sign-out; Reception ordered by status with expected/actual check-in; one Patient column; admin dashboard by date; HR calendar; report cards regrouped; history stays in Reports; text button for suggested text; floating test data. Check 707 ok. Uncommitted, awaiting the user.
- **Production deployed:** PR #15 merged (`3e64395`) on the user's instruction; Vercel production serves the multi-hospital build. Field Test Guide updated with the new tasks.
- **Multi-hospital platform** in PR #15 (not merged): hospital network, cross-hospital search/compare, per-hospital policies, desk-confirmed requests, wait estimates beside the state (D-011), Reception tokens, platform admin, doctor workspaces. Memory + narrated video committed (`ff33ac1`). QA round of three parallel testers fixed (`c94f6b0`); Figma page "Multi-hospital — synced with app" added.
- **Apple HIG pass** on the new screens: sort chips back to the 44 px chip height (were 36 px); quick-action tiles keep the 14 px label, "Prescrip-tions" breaks with a soft hyphen (was shrunk to 13 px). Check 696 ok. Figma page "Multi-hospital — synced with app" updated to match (B02, MH06, MH08 chips; MH09, SH02, SH03 tiles; "5 doctors" count).

## 2026-12-08
- **Production deployed** `40b6e8e` to Vercel (was the Nov 29 build, missing PRs #12–#14). Check passed on the build first. Vercel project connected to GitHub by the user.
- **Memory system** added: `memory/`, `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `.claude/settings.json` SessionStart hook (D-008). Uncommitted.
- **Demo video narrated:** six Kokoro voice lines mixed onto `demo/clinica-demo.mp4`; picture unchanged (D-006). Uncommitted.
- Outside the repo: Figma Reception row tags top-aligned, Doctor Dashboard close button added, booking ⋮ removed (D-005); case-study artifact updated (D-007).

## 2026-12-07
- PR #14 Restyle to DESIGN-apple.md: Action Blue, system type, pills, hairlines; demo video added (`8eb81b7`).
- PR #13 Z36 sample receipt (Aug 12 visit paid with eSewa) and Z35 Large text setting.
- PR #12 Polish pass: semibold headings, OPD room on the appointment card, tidier arrivals rows.
- Outside the repo: Figma restyled to match (tokens, 63 text styles, components).

## 2026-11-04
- PR #11 Confirmed screen shows the payment outcome first. PR #10 design review (Home greeting, full booking summaries, nothing pre-decided for the doctor). PR #9 responsive pass. PR #8 run 7 fixes (Z01–Z30). PR #7 and #6 run 6 fixes (Y01–Y26).

## 2026-11-03
- PR #5 full Nepali, lab trend line, sample privacy policy, CI check workflow. PR #4 usability findings from runs 1–5.

## 2026-10-07 to 2026-10-09
- PR #1 frontend converted to React + Vite. PR #2 edge-case panel split by app; doctor, staff and booking design round. PR #3 README rewrite.
