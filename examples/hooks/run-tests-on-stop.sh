#!/usr/bin/env bash
# Stop hook — run the test suite when Claude finishes its turn.
#
# Runs the project's tests and surfaces the result. By default this is
# informational (exit 0). If you want Claude to keep working until tests pass,
# uncomment the exit-2 branch: exit code 2 on a Stop hook blocks the stop and
# feeds stderr back to Claude so it continues. (Use with care — it can loop.)
set -euo pipefail

output=$(npm test --silent 2>&1) || status=$?
echo "$output" | tail -30

# if [ "${status:-0}" -ne 0 ]; then
#   echo "Tests are failing — fix them before stopping." >&2
#   exit 2
# fi

exit 0
