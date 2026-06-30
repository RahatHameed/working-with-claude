# Example: hooks

Hooks run a command automatically at a point in Claude Code's lifecycle. The *harness* runs them, so
they happen deterministically — this is how you enforce "always do X" instead of hoping the model
remembers. See the guide: [../../guides/hooks-and-automation.md](../../guides/hooks-and-automation.md).

> Verified against the Claude Code hooks docs (https://code.claude.com/docs/en/hooks). The schema can
> evolve — if a snippet doesn't take effect, check the current docs. These use the canonical,
> stable form (a `command` string + reading the event JSON from stdin).

## Files

| File | Event | What it does |
|---|---|---|
| [block-protected-path.sh](block-protected-path.sh) | `PreToolUse` | Denies edits to `vendor/`, `node_modules/`, `.env*`, `.git/` |
| [format-changed-file.sh](format-changed-file.sh) | `PostToolUse` | Formats the file Claude just edited (prettier / ruff) |
| [run-tests-on-stop.sh](run-tests-on-stop.sh) | `Stop` | Runs the test suite when a turn finishes |
| [session-context.sh](session-context.sh) | `SessionStart` | Injects branch + recent commits into context |
| [settings.example.json](settings.example.json) | — | Wires all four into `settings.json` |

## Install

1. Copy the scripts to your project's `.claude/hooks/` and make them executable:
   ```bash
   mkdir -p .claude/hooks
   cp examples/hooks/*.sh .claude/hooks/
   chmod +x .claude/hooks/*.sh
   ```
2. Merge the `hooks` block from [settings.example.json](settings.example.json) into your settings file
   (see precedence below). Hooks reload immediately — no restart needed.

## How hooks work (the essentials)

- **Structure:** `hooks` → *event name* → array of `{ matcher, hooks: [ { type: "command", command } ] }`.
- **Matcher** (tool-level events like `PreToolUse`/`PostToolUse`) matches the **tool name** —
  `"Edit|Write"`, `"Bash"`, `"*"` for all. Events like `Stop` and `SessionStart` take no tool matcher
  (omit it).
- **Input:** the script receives the event as JSON on **stdin**. Parse with `jq` — e.g.
  `jq -r '.tool_input.file_path'` for the file an Edit/Write targets.
- **Blocking:** a `PreToolUse` hook that exits **2** denies the action; its **stderr** is shown to
  Claude as the reason. Exit **0** allows. (On a `Stop` hook, exit 2 instead keeps Claude working.)
- **Injecting context:** a `SessionStart` hook's **stdout** is added to the session context.

## Settings file precedence (lowest → highest)

| File | Scope | Committed? |
|---|---|---|
| `~/.claude/settings.json` | all your projects | no (personal) |
| `.claude/settings.json` | this project | yes — shared with the team |
| `.claude/settings.local.json` | this project | **no** — gitignore it |

Put **shared, safe** hooks in `.claude/settings.json`; put machine-specific or experimental ones in
`.claude/settings.local.json`. Never commit secrets in any of them
([why](../../best-practices/security-and-secrets.md)).

## Tips

- **Keep hooks fast and best-effort.** A slow or crashing PostToolUse hook is felt on every edit —
  format hooks should `|| true` so a formatter hiccup never blocks work.
- **Only block when you mean it.** Reserve exit-2 for genuine guardrails (protected paths); don't make
  every check blocking.
- **A hook, not a preference.** "From now on, always do X" belongs here, not in `CLAUDE.md` — the
  harness guarantees it runs ([memory vs. hooks](../../guides/hooks-and-automation.md)).
