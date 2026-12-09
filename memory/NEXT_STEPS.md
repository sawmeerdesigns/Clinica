# Next steps

_For the next agent. Written 2026-12-09 at the end of session 002. Verify against git before acting._

## 1. Get the multi-hospital PR reviewed (T-008)
- **Check first:** `git log origin/feat/multi-hospital` (not pushed as of 2026-12-09) and `gh pr list`.
- **Action:** ask the user: "Push `feat/multi-hospital` and open a PR?" On yes: `git push -u origin feat/multi-hospital`, `gh pr create` (body ends with the Claude Code line). Then they try the Vercel preview. Fix what they raise on the branch. Merge only on their OK (merging deploys production, D-010).
- **Demo sign-ins:** platform admin `CL-PA-01` / `clinica` (README table).

## 2. Then
- T-009 Figma + case study for the new screens (one Figma agent at a time, D-004).
- I-009 Nepali review of new strings. T-010 desktop workspace switcher.

## Context
- Decisions D-011 to D-013; session report `sessions/2026-12-09-session-002.md`.
