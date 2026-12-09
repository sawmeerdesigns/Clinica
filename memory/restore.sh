#!/bin/sh
# Prints the memory checkpoint and the repo's real state, for any agent starting a session.
# Claude Code runs it from the SessionStart hook in .claude/settings.json; other agents run: sh memory/restore.sh
cd "$(dirname "$0")/.." || exit 0
echo "=== Clinica memory restore. Follow memory/README.md 'Start of session' before changing anything. ==="
last=$(git log -1 --format='%cd (%cr)' --date=short -- memory 2>/dev/null)
echo "--- memory last committed: ${last:-not yet committed}. If that is weeks old, treat memory as possibly stale and verify it."
echo "--- commits since then:"; git log --oneline "$(git log -1 --format=%H -- memory 2>/dev/null)..HEAD" 2>/dev/null | head -20
cat memory/CURRENT_STATE.md memory/NEXT_STEPS.md 2>/dev/null
echo "--- git status"; git status -sb 2>/dev/null
echo "--- last 5 commits"; git log -5 --oneline 2>/dev/null
exit 0
