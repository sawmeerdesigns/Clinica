# Current state

_Rewrite in place; never append history here (that goes in sessions/ and CHANGELOG.md)._

## Checkpoint

- **Last updated:** 2026-12-09, session 002 (Claude Code, Opus 5.5).
- **Active objective:** field test 1 and 2 fixes (FIXES.md FT01–FT20) and 32 px sort chips, on local branch `fix/sort-chips-32`. **Uncommitted**: the user has not yet approved commit/push.
- **Production:** https://clinica-green-beta.vercel.app serves `main` at `3e64395` (PR #15). It does not have the field-test fixes yet.
- **Last updated (2):** 2026-12-10.
- **Last verification:** local `node check.cjs` 714 ok, exit 0, `page errors: []` with the FT changes. Production check after the PR #15 merge: 696 ok.
- **Field Test Guide** (Claude Doc SVixs8iGiJy1oPCBNtXvb5): new tasks P4–P6, D4, R4, PA1–PA3, and a Results section for T1 and T2 (status "Fixed, not yet live").
- **Figma:** sort chips at 32 px synced (B02, MH06, MH08). The FT changes are not in Figma yet.
- **Blockers:** the user's OK to commit, push and merge.
- **Immediate next action:** NEXT_STEPS §1.
