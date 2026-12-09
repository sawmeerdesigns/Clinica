# Agent instructions: Clinica

Clinica is a React + Vite clickable prototype of a hospital appointment and management system. See `README.md` to run it and `memory/PROJECT.md` for what it is.

## Memory is mandatory

This repo keeps its own memory in `memory/`, so no session depends on chat history. The full protocol is in `memory/README.md`. In short:

1. **Before any change:** run `sh memory/restore.sh` (Claude Code runs it automatically at start-up). Read `memory/README.md`, `PROJECT.md`, `CURRENT_STATE.md`, `TASKS.md`, `NEXT_STEPS.md` and the latest entry in `SESSION_LOG.md`, plus the relevant parts of `ARCHITECTURE.md`, `DECISIONS.md` and `KNOWN_ISSUES.md`.
2. **Verify memory against the repo** (`git status`, `git log`, `gh pr list`, the files involved). Where they disagree, the repo wins: correct memory and say so.
3. **Give the user a recovery summary** before starting work: project, last session, done, unfinished, changes since, blockers, next action. "Continue where we left off" means: do the verified next action in `NEXT_STEPS.md`.
4. **Keep memory current while working.** Update the Checkpoint in `CURRENT_STATE.md` at milestones and before risky or long operations; update tasks, decisions and issues as they happen.
5. **Before ending:** sync `TASKS.md`, `CURRENT_STATE.md`, `NEXT_STEPS.md` (and the changelog, decisions, issues and architecture where relevant), write a report in `memory/sessions/` and add it to `SESSION_LOG.md`. If interrupted, update the Checkpoint first.
6. **Never invent history** or mark unverified work as done. Never write secrets or private data in `memory/`: this repo is public.

## Working rules

- Never commit or push without the user's OK. Use a branch and a PR, never commit to `main` directly. Don't commit `.gemini/` or `.DS_Store`.
- Verify app changes with `npm run check` against the dev server (all "ok", exit 0, `page errors: []`). CI runs the same on every PR.
- `FIXES.md` is the record of every usability finding, fix and product decision. Cite finding IDs in code comments, as the existing code does.
- The app in `src/` is the design source of truth; Figma must follow it (memory D-001). Specialised agent notes: `memory/agents/README.md`.
