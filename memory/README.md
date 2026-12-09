# Memory system

Persistent project memory for AI coding agents (Claude Code, Gemini CLI, Codex, or anything that reads `AGENTS.md`). It lets a fresh session, minutes or months later, know what Clinica is, what was done, and what to do next, without any chat history.

**This repo is public.** Everything here is published when committed. Never write secrets, tokens, passwords, personal emails, private links or private file keys in `memory/`.

## Files

| File | Holds | Changes |
|---|---|---|
| `PROJECT.md` | What Clinica is, stack, constraints, stage | Rarely |
| `ARCHITECTURE.md` | How the code is built and verified | When structure changes |
| `CURRENT_STATE.md` | **Checkpoint**: latest verified state, what's in flight, next action | Every milestone; rewrite in place |
| `NEXT_STEPS.md` | Exact continuation instructions for the next agent | End of every session |
| `TASKS.md` | Tasks by status, with IDs and evidence | When a task moves |
| `DECISIONS.md` | Append-only decision log (D-NNN) | When a decision is made |
| `KNOWN_ISSUES.md` | Bugs, limits, risks (I-NNN) | When found or resolved |
| `CHANGELOG.md` | Dated record of meaningful changes | After a change lands |
| `SESSION_LOG.md` | One line per session, linking its report | End of every session |
| `sessions/` | Full per-session reports, `YYYY-MM-DD-session-NNN.md`, never overwritten | One per session |
| `agents/` | Notes for specialised agents (Figma, video, QA) | As needed |
| `restore.sh` | Prints the checkpoint, next steps and git state | Run at start |

Product-level fixes and decisions from the usability runs live in `../FIXES.md`, the existing source of truth. Memory links to it rather than copying it.

## Start of session (mandatory, before any change)

1. Read `AGENTS.md` (Claude Code reads it through `CLAUDE.md`).
2. Run `sh memory/restore.sh`. In Claude Code a SessionStart hook runs it for you and its output is already in context.
3. Read `PROJECT.md`, `TASKS.md`, the newest entry in `SESSION_LOG.md`, and the latest report in `sessions/`. Read `ARCHITECTURE.md`, `DECISIONS.md` and `KNOWN_ISSUES.md` only for the parts the task touches.
4. **Verify against the repo.** Compare memory with `git status`, `git log`, open PRs (`gh pr list`) and the files named in `NEXT_STEPS.md`. Commits after the checkpoint's date, or a task marked open that git shows merged, mean memory is stale: fix memory first, and say so.
5. Give the user a recovery summary: what the project is, last session date and outcome, done, unfinished, changes since, blockers, recommended next action. On "continue where we left off", do the verified next action.

Memory is old but not wrong by default. Check a claim against the code before changing it.

## During the session

Update the relevant file when a task completes or blocks, a decision is made, a bug is found or fixed, architecture or dependencies change. Before anything risky or long (a big refactor, a Figma batch, a render), rewrite the **Checkpoint** in `CURRENT_STATE.md` first: objective, last done, current operation, files in flight, last verification, next action. Never mark unfinished work as done; "attempted" is not "completed".

## End of session (mandatory)

1. Check `git status` and `git diff --stat`; compare with what memory says.
2. Update `TASKS.md`, `CURRENT_STATE.md`, `NEXT_STEPS.md`; and `CHANGELOG.md`, `DECISIONS.md`, `KNOWN_ISSUES.md`, `ARCHITECTURE.md` where something changed.
3. Write `sessions/YYYY-MM-DD-session-NNN.md` from `sessions/README.md`'s template (next number = last in `SESSION_LOG.md` + 1).
4. Add the line to `SESSION_LOG.md`.
5. Read the changed memory files once for contradictions.
6. Tell the user: done, files changed, pending, blockers, test result, whether memory was synced, next step.

If the user stops abruptly, update the Checkpoint before anything else. Never say memory was synced if an update failed.

## Git

Git is evidence, not a substitute for memory. Never commit or push (memory included) without the user's OK. Work goes on a branch with a PR, never straight to `main`. Record commit hashes and PR numbers in reports.

## Several agents

All agents use this one memory and the same start/end steps. Before writing a memory file, re-read it (another agent may have changed it) and edit only your part; never rewrite another agent's entry. Claim a task by setting it to In progress with your agent name and date in `TASKS.md`. Parallel work is rare here; if two agents must run at once, each edits only its own session report and one of them, named by the user, merges into the shared files. Figma: one Figma agent at a time (shared rate limit, see `agents/README.md`).
