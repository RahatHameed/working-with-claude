#!/usr/bin/env bash
# PreToolUse hook — deny edits to protected paths.
#
# Reads the tool-call JSON on stdin and checks the target file path.
# Exit code 2 BLOCKS the action; whatever we write to stderr is shown to Claude
# as the reason. Exit 0 = allow.
set -euo pipefail

file=$(jq -r '.tool_input.file_path // empty')

case "$file" in
  */vendor/*|*/node_modules/*|*.env|*.env.*|*/.git/*)
    echo "Refusing to edit protected path: $file" >&2
    exit 2 ;;
esac

exit 0
