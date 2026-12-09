# Tasks

IDs are permanent (T-NNN, next free: T-008). Move a task between sections; don't delete it. "Done" needs evidence.
Product-level findings (F/R/T/V/W/Y/Z IDs) are tracked in `../FIXES.md`, not here.

## In progress

_(none)_

## Pending

### T-001 Commit the narrated demo video and the memory system
- Priority: high. Status: waiting for user approval to commit.
- Files: `demo/clinica-demo.mp4`, `memory/**`, `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `.claude/settings.json`.
- Accept: on a new branch, PR opened against `main`, CI green. Don't commit `.gemini/` or `.DS_Store`.
- Verify: `gh pr checks`.

### T-002 Retake the case study's section 16 "after" screenshots
- Priority: low. Status: offered to the user 2026-12-08, not confirmed.
- Context: they show the pre-restyle look; text was reworded to say so (D-007).
- Accept: new screenshots from today's app replace the "after" images in the case-study artifact.

## Blocked (need people, not code)

### T-003 Product reviews listed in FIXES.md "Needs product input"
- Legal review of the sample privacy policy (T26); a native Nepali speaker's read of translations; clinician sign-off on HbA1c wording and the red-flag walk-in message (Y17, Z-run).
- Owner: the user / the hospital. No code action until feedback arrives.

## Deferred

### T-004 Z34 clock mismatch (patient 9:41 vs staff 4:52 PM)
- Deferred in FIXES.md: aligning would break the main booking story.

### T-005 Z35 Bikram Sambat dates everywhere
- Partial in FIXES.md: Large text shipped; dates stay AD except date of birth.

### T-006 Moderated test with real people
- Planned in the case study (6 participants, 2 days); not run. Not a code task.

## Done

### T-007 Restyle, Figma sync, narrated demo, case-study update (2026-12-07 → 12-08)
- Restyle merged: PR #14 (`40b6e8e`). Polish pass PR #12, receipt + Large text PR #13.
- Figma matches the app: tokens, 63 text styles to Inter, components, Reception row tags top-aligned (new Align variant), Doctor Dashboard close button, booking ⋮ removed. Evidence: agent screenshots 2026-12-07/08.
- Demo narrated with Kokoro (verified md5/loudness/placement); not committed (T-001).
- Case study artifact: Concept 03 rationale, current-look mockups, video embedded, privacy comparison removed.
