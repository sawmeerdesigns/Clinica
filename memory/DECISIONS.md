# Decisions

Append-only. To change a decision, add a new one that supersedes it and set the old one's status to "Superseded by D-NNN". Next free ID: D-011.
Product and UX decisions from the usability runs are in `../FIXES.md` ("Decisions taken"); they are not repeated here.

### D-001 The app is the source of truth; Figma must match it
- Date: 2026-10-09. Status: active.
- Context: Figma and the coded prototype had drifted (IDs, calendar, eSewa prompt).
- Decision: when they differ, fix Figma. Alternatives: Figma as master; tolerate drift. Reason: the coded app is tested by check.cjs; Figma isn't.
- Consequence: every visual change needs a Figma follow-up.

### D-002 Restyle to the Apple-style design language
- Date: 2026-12-07. Status: active. Evidence: PR #14.
- Decision: one Action Blue `#0066cc`, system type, pills and hairlines, per `DESIGN-apple.md` (kept outside the repo). Prototype first, then Figma.

### D-003 Figma uses Inter where the app uses SF Pro
- Date: 2026-12-07. Status: active.
- Context: "SF Pro Text" isn't available in Figma on this account. Inter is the app's own fallback off Apple devices.

### D-004 Run one Figma agent at a time, batching calls
- Date: 2026-11-03. Status: active.
- Context: the Figma MCP (Education plan) has a call cap shared by all agents; a 4-agent sync hit it. Sequential agents never have since (~20 calls per job).

### D-005 Top-aligned status tag only on Reception arrival rows
- Date: 2026-12-08. Status: active.
- Context: the app top-aligns the tag (`.tag.s12 { align-self:flex-start }`); instance overrides can't, and the same component draws doctor queue rows, where centred is right.
- Decision: added variant property Align = Center (default) / Top to Content/Patient; switched only the 72 Reception rows.

### D-006 Demo video: spoken narration, no music, local Kokoro voice
- Date: 2026-12-08. Status: active.
- Context: user asked for narration explaining the flow, no music. HeyGen voices need the paid HyperFrames Pro plan; the user chose free local Kokoro (voice `af_heart`).
- Decision: keep the picture byte-identical; add one voice line per scene with ffmpeg. Alternative: re-render the video (rejected by the user).

### D-007 Case study wording
- Date: 2026-12-08. Status: active.
- Concept 03 (contained app bar) gets a "Why it's simpler" rationale for older / less tech-confident patients, citing the test personas, not real participants.
- Removed every claim that people weren't worried about privacy (finding 04, Reflection), at the user's request.
- Section 16 "after" screenshots relabelled as end-of-testing, pre-restyle (until T-002).

### D-008 Repository memory system
- Date: 2026-12-08. Status: active.
- Decision: Markdown memory in `memory/`, protocol in `AGENTS.md`, imported by `CLAUDE.md` and `GEMINI.md`; a Claude Code SessionStart hook runs `memory/restore.sh`.
- Alternatives: per-agent private memory only (not portable, invisible to other agents); a database or MCP server (unneeded dependency).
- Consequence: memory is public with the repo, so it must stay free of private data.

### D-009 No automatic end-of-session hook
- Date: 2026-12-08. Status: active.
- Context: Claude Code's Stop hook fires after every reply and SessionEnd can't make the agent write. The end-of-session sync is a protocol step in AGENTS.md, not automation.

### D-010 Vercel deploys from GitHub
- Date: 2026-12-08. Status: active.
- Context: production sat on a Nov 29 manual deploy while `main` moved on (PRs #12–#14).
- Decision: the user connected the Vercel project to the repo, so `main` deploys production automatically. Manual `vercel deploy --prod` only from a clean checkout of `main`, after `npm run check` passes on the build.

### D-011 Show an estimated wait beside the visit state
- Date: 2026-12-09. Status: active. Supersedes the case study's "a state, never an estimate".
- Context: the user asked for the estimated waiting time "along with the state" (patient problem 20).
- Decision: `waitEst(doc, time, self)` in `staff.jsx` counts people ahead in that doctor's real queue (waiting/with, earlier time or walk-in) × the hospital's `avg` minutes, minimum 5. Always shown with the state and labelled an estimate that can change. Running late adds ~20 min.
- Consequence: Home, Care visit day, walk-in (B10) and Reception show it; FLOW captions updated.

### D-012 City Hospital is one tenant of a network
- Date: 2026-12-09. Status: active.
- Decision: `HOSPITALS` in `data.js` with fictional Lakeside (`lk`), Hillview (`hv`, desk-confirmed) and Riverside (`rv`, pending). Network doctors share the `DOCTORS` table with an `h` field; one person at two hospitals has a separate listing with `pid` (Dr. Sharma: `ps`, `ps_lk` Saturdays). Hospital status is runtime (`S.hStatus`, `live()`), so the platform admin's approve/suspend changes patient search.
- Staff apps stay City Hospital's workspace (data isolation); the platform admin sees hospitals, never patient records.
- Alternatives: a full tenant switcher for staff (skipped: no spec need, big diff).

### D-013 Policy-driven booking rules per hospital
- Date: 2026-12-09. Status: active.
- Decision: fee (`feeOf`), closed days (`offOn`), confirmation (`instant`/`desk`), cancellation text, late window (`lateHrs`) and partial refund (`refund`) live on the hospital and are shown on Review before booking. A desk-confirmed booking is a "Request sent" until confirmed (the prototype confirms after 8 s). A visit the hospital moves is always fully refundable.

### D-014 Field test 1 changes that reverse earlier calls
- Date: 2026-12-09. Status: active. Source: the first real-person test (FIXES.md FT01–FT13).
- Sign-out confirm is red (destructive) in every app; supersedes "reversible, so Brand, not red".
- A wallet payment is asked on Review, before the booking is made (Pay or Pay later both book); supersedes "book first, then hand off to the wallet on Confirmed".
- Review booking no longer shows the Confirmation row; how a hospital confirms is on its page, Compare and the Request sent screen.
- Sort chips are 32 px tall with a 44 px tap area (the user's call, 2026-12-09).
- The doctor's own queue (phone and desktop) says "With you"; Reception and admin keep "With doctor" (field test 2, FT16).
