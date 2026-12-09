# Next steps

_For the next agent. Written 2026-12-08 at the end of session 2026-12-08-session-001. Verify against git before acting._

## 1. Get approval, then ship T-001 (highest priority)

- **Objective:** commit the narrated demo video and the memory system.
- **Check first:** `git status` should show `demo/clinica-demo.mp4` modified and `memory/`, `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `.claude/` new. If they're already on `main` or in an open PR (`gh pr list`), mark T-001 done instead.
- **Exact action:** ask the user "Commit the narrated video and memory system on a branch and open a PR?" On yes: `git switch -c chore/memory-and-narration`, `git add demo/clinica-demo.mp4 memory AGENTS.md CLAUDE.md GEMINI.md .claude/settings.json` (never `.gemini/` or `.DS_Store`), commit, push, `gh pr create`.
- **Expected outcome:** PR open, CI (`check`) green. No app code changes, so the check result should match `main`.
- **Risk:** the mp4 is ~5 MB; fine for git, but don't re-commit new renders casually.

## 2. Then, only if the user wants them

- T-002: retake the case study's section 16 "after" screenshots from today's app.
- Figma: any new visual change in `src/` needs a Figma follow-up (D-001), one agent at a time (D-004).

## Context a fresh agent needs

- Product decisions and the full fix history: `FIXES.md`. Don't redo listed fixes.
- The app is the design source of truth; Figma follows (D-001).
- Nothing is blocked technically; T-003 waits on outside reviewers.
