# Current state

_Rewrite in place; never append history here (that goes in sessions/ and CHANGELOG.md)._

## Checkpoint

- **Last updated:** 2026-12-08, session 2026-12-08-session-001 (Claude Code, Opus 5.5)
- **Status:** prototype complete and green on `main` (CI build + check passed on `40b6e8e`, the PR #14 merge, 2026-12-07). No feature work in flight.
- **Active objective:** set up this memory system; it is written but **not committed**.
- **Last completed:** memory files created; before that, case study updated and narrated demo video produced.
- **Current operation:** none in flight.
- **Files changed, uncommitted:** `memory/**`, `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `.claude/settings.json`, `demo/clinica-demo.mp4` (narration added). Untracked and not ours: `.gemini/`, `.DS_Store`.
- **Last verification:** narrated video: picture stream md5 identical to the committed one, audio stereo AAC at -16 LUFS, each line starts at its scene. `check.cjs` passed on a clean build of `origin/main` (`40b6e8e`) on 2026-12-08, exit 0, `page errors: []`.
- **Production:** https://clinica-green-beta.vercel.app serves `40b6e8e` (deployed 2026-12-08 after `check.cjs` passed on that build, exit 0, no page errors). Vercel is now git-connected.
- **Blockers:** none technical. Commits wait for the user's OK.
- **Known incomplete:** see TASKS.md T-001, T-002, T-003.
- **Immediate next action:** ask the user to approve committing T-001 (video + memory) on a branch with a PR.
