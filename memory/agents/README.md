# Agent-specific notes

Extra context for specialised agents. Central rules in `../README.md` and `../../AGENTS.md` always win; nothing here may contradict them. Add a section only when a kind of agent has knowledge the others don't need.

## Figma agent

- File key and nodes: `../PROJECT.md`. The app is the truth (D-001).
- **One Figma agent at a time**, batch edits into few `use_figma` calls, keep a resume log in the session scratchpad (D-004). Budget about 20 calls per job.
- Load the figma-use skill before `use_figma`. Call `create_session` first.
- Fonts: Inter in Figma (D-003). Don't touch the Change Log page (I-005).
- Instance overrides can't change auto-layout alignment or absolute position; change the main component, usually via a new variant with the old look as default (D-005).

## Video / demo agent

- Output: `demo/clinica-demo.mp4`, 60.5 s, 1920×1080, 30 fps. Scenes: intro 0–4.5, booking 4.5–21, Reception 21–30, doctor 30–46.5, result 46.5–54.5, end 54.5–60.5.
- Narration (Kokoro `af_heart`) starts at 0.6, 6.0, 22.5, 31.5, 48.0, 56.0 s; script in `../sessions/2026-12-08-session-001.md`. No music (D-006).
- To change audio only: keep `-c:v copy` and confirm the video stream md5 is unchanged.
- The HyperFrames source project is gone (I-001).

## QA agent

- `npm run check` against a running dev server; pass = all "ok", exit 0, `page errors: []`. When behaviour changes, update `check.cjs` and record the count change in FIXES.md's "check.cjs changes".

## Case-study / docs agent

- The case study is a Claude artifact owned by the repo owner (link not stored: public repo). Read it before editing; edit with small replacements.
- Simulated test personas are not real participants; never present them as research evidence.
