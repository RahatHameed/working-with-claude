#!/usr/bin/env bash
# PostToolUse hook — format the file Claude just edited.
#
# Claude Code pipes the tool-call JSON to this script on stdin; we read the
# edited file's path from it (.tool_input.file_path) and format just that file.
# Exit 0 always — formatting is best-effort, it should never block the edit.
set -euo pipefail

file=$(jq -r '.tool_input.file_path // empty')
[ -z "$file" ] && exit 0
[ -f "$file" ] || exit 0

case "$file" in
  *.ts|*.tsx|*.js|*.jsx|*.json|*.css|*.md)
    npx --no-install prettier --write "$file" >/dev/null 2>&1 || true ;;
  *.py)
    ruff format "$file" >/dev/null 2>&1 || true ;;
esac

exit 0
