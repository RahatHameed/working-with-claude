#!/usr/bin/env bash
# SessionStart hook — print repo context at the start of a session.
#
# Whatever this script writes to stdout is added to Claude's context for the
# session, so it starts already knowing the branch and recent work.
set -euo pipefail

echo "## Repo context (injected at session start)"
echo "Branch: $(git branch --show-current 2>/dev/null || echo 'n/a')"
echo
echo "Recent commits:"
git log --oneline -5 2>/dev/null || echo '  (no git history)'

exit 0
