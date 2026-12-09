# Project

_Stable facts. Last verified 2026-12-08 against the repo, README.md and FIXES.md._

## What it is

**Clinica** is a clickable prototype of a patient appointment and hospital management system for a fictional "City Hospital" in Kathmandu. One shared demo day plays out across every role: a visit the doctor completes appears on the patient's phone; a walk-in Reception registers lands in the doctor's queue. It is a product-design portfolio piece with a case study, a Figma file and a demo video. There is no backend; all data is in-memory sample data.

## Audience

- Users modelled: patients (primary; families often share one phone; some older or new to smartphones; Nepali and English), doctors, Reception, HR, hospital administration.
- Real audience of the prototype: design reviewers, recruiters, stakeholders.

## Surfaces (tabs in the prototype)

- **Patient** (phone): SMS sign-in, booking with eSewa/pay-at-desk, Care, Health records with PIN lock, medicines, Ask (answers only from own records), Profile (Nepali, Large text).
- **Doctor (Mobile)** and **Doctor Dashboard** (desktop): queue, complete a visit, review/release/take back lab reports.
- **Reception**: check-in, walk-ins, patients. **HR**: staff, leave, attendance. **Top Level Management**: doctors, departments, patients, roles.
- Review panels: Full flow, Empty cases, Edge cases.

## Stack

React 19 + Vite 8, plain CSS (`src/styles.css`), Playwright click-through check (`check.cjs`), GitHub Actions CI, Vercel deploy (project "clinica"). One vendored script: Nepali date converter. Node 22 in CI.

## Constraints

- Prototype only: no server, no real auth, no real payments, fictional clinical ranges.
- Patient UI is a 375 px phone; staff tools are 1440 px desktop, and both must reflow at 900 and 390 px.
- Visual language: Apple-style restyle (`../DESIGN-apple.md`, outside the repo): one Action Blue `#0066cc`, system font, pills, hairlines.
- The app in `src/` is the source of truth for design. The Figma file must match it (D-001).
- Repo is public: no private data in commits.

## Stage (as of 2026-12-08)

Usability-hardened prototype after 7 simulated usability runs (191 findings, all critical fixed, see FIXES.md), a responsive pass, a design review and the Apple-style restyle (PR #14). Figma synced to the restyle. Narrated 60 s demo video produced. A moderated test with real people is planned but has not run.

## Related material (outside the repo)

- Figma design file: key `zw3saW6ot26E6gWH20K3ux` (already public in `src/` headers). Section 1 node 647:22381; page "Section 1 — synced with app" node 707-3078. Its Change Log page is kept in the old look on purpose.
- Case study, PRD, usability-run reports: Claude artifacts owned by the repo owner.
- Demo video source (HyperFrames project): was at `~/Desktop/clinica-demo`, missing as of 2026-12-08 (I-001).
