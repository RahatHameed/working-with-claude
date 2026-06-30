# Hooks and automation

A **hook** runs a command automatically at a point in the Claude Code lifecycle (before/after a tool
runs, when a session stops, etc.). Hooks are how you enforce "always do X" — the *harness* executes
them, so they happen deterministically rather than relying on the model to remember.

## Memory vs. hooks — an important distinction

- **Memory / `CLAUDE.md`** = things the model should *know and prefer*. Soft; the model may or may not
  act on them.
- **Hooks** = things that should *always happen automatically*. Hard; the harness runs them.

> "From now on, whenever X, do Y" is a **hook**, not a preference. If it must be automatic, configure
> it in `settings.json`.

## Common uses

- Run a formatter/linter after every edit.
- Run tests when a session ends.
- Block edits to protected paths.
- Inject context or a reminder at session start.

## Where they live

`settings.json` (project or user). Keep machine-specific or secret settings in
`settings.local.json`, which should not be committed.

> TODO: add concrete hook examples you actually use — see [../examples/hooks/](../examples/hooks/).

## See also

- [Writing a CLAUDE.md](writing-claude-md.md)
- [Security and secrets](../best-practices/security-and-secrets.md)
