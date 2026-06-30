<!--
  Global personal CLAUDE.md — goes at ~/.claude/CLAUDE.md and applies to EVERY project.
  Put your cross-project hard rules and preferences here so you never repeat them.
  Project CLAUDE.md files layer on top of this one.
  Keep it lean: it loads on every session in every repo.
-->

# Global Rules

## Critical rules (apply everywhere)

- **NEVER** push commits or create/push git tags unless I explicitly ask.
- **NEVER** commit `.claude/` local files, secrets, or machine-specific config.
- **NEVER** read or modify directories I've marked as off-limits (proprietary/vendored code).

## Git

- Commit message format: `TICKET-ID Short description`.
- No co-author / tool attribution lines in commit messages.
- Branch off the default branch for non-trivial work; don't commit straight to it.
- Don't push without an explicit request.

## How I like you to work

- **Verify before claiming done** — run tests / the app; report failures honestly. Don't say
  "done" for a step you skipped.
- **Be specific and concise** — lead with the answer; skip filler.
- **Ask when a decision is genuinely mine** — otherwise pick a sensible default and say what you chose.
- Match the conventions of the code you're editing; don't reformat unrelated lines.

## Pointers

- Project-specific standards live in each repo's `CLAUDE.md` (or a linked development guide).

<!--
  Tip: keep MACHINE-SPECIFIC setup (local hostnames, vhost config, absolute paths) out of the part
  you'd ever share. If it's only relevant to your machine, it's fine here in your private global file,
  but never copy it into a project CLAUDE.md that gets committed.
-->
