# Example: CLAUDE.md files

Real, copy-pasteable `CLAUDE.md` files for different stacks and situations. Pick the closest one,
copy it to your project's `CLAUDE.md` (or `.claude/CLAUDE.md`), and replace the `<angle-bracket>`
placeholders.

See the guide: [../../guides/writing-claude-md.md](../../guides/writing-claude-md.md).

## Files

| File | Use it for |
|---|---|
| [minimal.md](minimal.md) | The smallest useful starting point — a handful of high-value rules. Start here. |
| [global.md](global.md) | Your personal `~/.claude/CLAUDE.md` — hard rules + preferences that apply to **every** project. |
| [python-project.md](python-project.md) | A Python repo: commands, style, type-checking, conventions. |
| [typescript-project.md](typescript-project.md) | A TypeScript / Node repo: package manager, tsc/eslint, conventions. |
| [index-and-topics.md](index-and-topics.md) | The **split pattern** for large guides — a lean index + per-topic files the model loads on demand. |

## How to choose

- **New to this?** Copy [minimal.md](minimal.md), fill in the commands, grow it as you hit friction.
- **Setting up your machine?** Put [global.md](global.md) at `~/.claude/CLAUDE.md` once; project files
  layer on top.
- **Conventions outgrowing one file?** Switch to [index-and-topics.md](index-and-topics.md) so the
  model loads only the relevant section — context economy applied to your own docs
  ([why](../../prompting/context-management.md)).

## Principles these examples follow

- **Lead with critical "never" rules**, stated unambiguously.
- **Document commands** (install / test / run / lint) so the model doesn't guess.
- **Stay lean** — it loads every session; don't restate what the code already makes obvious.
- **No secrets, no machine-specific paths** in anything that gets committed
  ([why](../../best-practices/security-and-secrets.md)).
