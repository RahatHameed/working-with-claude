# Git discipline

AI can move fast across many files — which makes good git habits more important, not less. The goal:
small, reviewable, reversible changes, and no surprise outward actions.

## Keep a human gate on outward / irreversible actions

- **Don't push without explicit request.** Generating commits is fine; publishing them is your call.
- **Never create or push tags** unless you mean to.
- **Confirm before destructive ops** — force-push, hard reset, branch deletion.

## Commit hygiene

- **Small, focused commits.** One logical change each — easier to review and revert.
- **Clear messages.** A consistent format (e.g. `TICKET-ID Short description`) keeps history readable.
- **Branch off main for non-trivial work**; don't commit straight to the default branch.

## Review before you commit

- Read the diff like a [code review](../guides/code-review-with-ai.md). AI changes can be broad; make
  sure every hunk is intended.
- Watch for **scope creep** — a "fix the bug" task that quietly reformats ten other files.

## Don't commit local AI state

- `.claude/` local settings, work-status notes, and machine-specific config generally shouldn't be
  committed. See [security-and-secrets](security-and-secrets.md).

## See also

- [Security and secrets](security-and-secrets.md)
- [Verification](verification.md)
