# Writing a CLAUDE.md

`CLAUDE.md` is project (or personal) memory: instructions that load automatically every session, so
you don't re-explain your rules each time. A good one is the difference between a model that follows
your conventions and one you correct repeatedly.

## Where they live

- **Global** (`~/.claude/CLAUDE.md`) — rules for *all* your projects (git style, hard "never" rules,
  personal preferences).
- **Project** (`<repo>/.claude/CLAUDE.md` or `<repo>/CLAUDE.md`) — rules for *this* codebase
  (architecture, conventions, commands, gotchas).

Project rules layer on top of global rules.

## What makes a good one

- **Lead with critical, non-negotiable rules.** State the "never do X" rules up front and
  unambiguously (e.g. "NEVER push without explicit request", "NEVER read proprietary vendor dirs").
- **Be specific and actionable.** "Use 4-space indent, match existing file style" beats "write clean
  code."
- **Document commands.** How to build, test, lint, run — so the model doesn't guess.
- **Capture non-obvious gotchas.** The things a new teammate would trip over.
- **Keep it lean.** It loads every session and costs context. Don't restate what the code already
  makes obvious.

## Split large guides into per-topic files

For anything beyond a short rule set, keep `CLAUDE.md` (or a `MODULE_DEVELOPMENT_GUIDE.md`) as a small
**index** of critical rules + navigation, and put detail in per-topic files the model loads only when
relevant. This is context economy applied to your own docs — see
[context-management](../prompting/context-management.md).

You can pull a shared guide in via import syntax so rules aren't duplicated per project:

```markdown
@ai-assisted-development/guides/module-development/MODULE_DEVELOPMENT_GUIDE.md
```

## What NOT to put in it

- Secrets, tokens, credentials (it may be committed and shared).
- Machine-specific paths that don't generalize (use local settings instead).
- Anything that changes per-task (use the prompt or a `WORK_STATUS.md`).

## Examples

Real, copy-pasteable `CLAUDE.md` files for different stacks live in
[../examples/claude-md/](../examples/claude-md/).

## See also

- [Building skills](building-skills.md) — for reusable *workflows*, not just rules
- [Hooks and automation](hooks-and-automation.md) — for "always do X automatically"
