# Known issues

IDs are permanent (I-NNN, next free: I-008). Mark resolved, don't delete.

| ID | Found | Issue | Affects | Status |
|---|---|---|---|---|
| I-001 | 2026-12-08 | The demo video's HyperFrames source project (`~/Desktop/clinica-demo`) no longer exists; only the rendered mp4 remains. Re-editing the visuals means rebuilding it. | `demo/clinica-demo.mp4` | Open. Not deleted by an agent; cause unknown. |
| I-002 | 2026-12-08 | The Kokoro voice was installed in a temporary session folder. Re-voicing needs `pip install kokoro-onnx soundfile` in a venv and `HYPERFRAMES_PYTHON` pointed at it. Script and timings are in the 2026-12-08 session report. | demo narration | Open, by design |
| I-003 | 2026-12-08 | HeyGen voice/music needs a paid HyperFrames Pro plan; the user declined. | demo audio | Won't fix |
| I-004 | 2026-11-03 | Figma MCP call cap is shared by every agent (Education plan). | Figma work | Workaround: D-004 |
| I-005 | 2026-12-07 | Figma's Change Log page still uses the old look (Open Sans, old hexes), kept as history on purpose. | Figma | Won't fix |
| I-006 | 2026-12-07 | Content-only Figma vs app differences may remain (e.g. selected 4:30 slot on the booking frame). Close button and ⋮ were fixed 2026-12-08. | Figma | Open, minor |
| I-007 | 2026-12-08 | `.DS_Store` isn't git-ignored and shows as untracked. | repo hygiene | Open, trivial |
| I-008 | 2026-12-09 | React "unique key" warning on Care's visit list. Fixed 2026-12-09 (`c94f6b0`): cards keyed. | console | Fixed |
| I-009 | 2026-12-09 | Nepali for new multi-hospital strings is machine-drafted inline (`L()`), and many new strings (hospital screens, compare) fall back to English. Needs native review (T-005). | i18n | Open |
| I-010 | 2026-12-09 | Doctor Dashboard (desktop, `desk.jsx`) has no hospital workspace switcher yet; only the phone app (D02w). Figma and the case study don't show the multi-hospital screens yet (D-001). | doctor desktop, Figma | Open |
| I-011 | 2026-12-09 | QA leftovers, deliberately not fixed: Paediatrics has no age check; the "running late" estimate isn't anchored to a clock time; the search field's focus ring is weak; radio groups take one Tab stop per option (pattern-wide); Payments keeps the old time after a reschedule (pre-existing); "N doctors" counts listings, so Dr. Sharma counts twice; the platform admin signs in on the page titled "Hospital management — City Hospital"; the patient never sees their token; editing an HR staff record fails "Phone number is required" (pre-existing, unverified on main). | various | Open |
| I-012 | 2026-12-09 | Inline `//` comments inserted mid-line by scripted edits swallowed code three times this session (Nepali dict, check Y11, doctor action). When editing with replacements, put comments at line end or on their own line, then build. | process | Lesson |

Deferred product limits (clock mismatch, BS dates, items needing legal/clinical/Nepali review) are in `TASKS.md` T-003 to T-005 and `../FIXES.md`.
