---
name: readiness-gate
description: Pre-push readiness gate — run the project's full local check suite (typecheck, tests, lint, build) the way CI will, plus the conventions a reviewer would flag, and report a pass/fail checklist with fixes. Use before pushing a branch or requesting review, to catch failures locally instead of waiting on a slow CI run.
---

# Readiness Gate

The teaching point of this example is **assists but does not ship, and is honest over green.** It runs
the real checks and reports — it does not fix, stage, commit, or push. And it never reports a check as
passing if the check couldn't actually run.

## Inputs

- **Diff scope** (optional): default = current branch vs upstream, else the repo default branch.

## Process

### 1. Discover the checks (don't hardcode)

Read what the project *actually* runs — hook config (e.g. `lefthook.yml`), `package.json` scripts,
`composer.json` scripts, the guide loaded by `CLAUDE.md`. **State the resolved command list before
running anything.** If a toolchain half is absent, say so; if a configured command can't be located,
flag it — don't pretend it passed.

### 2. Run the mechanical gate

Run each discovered check, capture output, report **PASS / FAIL + the failing tail**:
- typecheck, lint, unit tests, static analysis
- **build no-drift** — run the build, then check the output dir is unchanged
  (`git status --porcelain <build-dir>`). Any change = the committed bundle is stale = **FAIL** (it
  passes for the author but breaks CI). Leave the rebuilt files in place — committing them is the fix.

Never report green if the runner couldn't even start (wrong toolchain version, missing DB).

### 3. Convention checks (judgment, not commands)

Apply the project's rules to the diff — changelog for user-facing changes, tests for new code, commit
message format, new files actually staged. Flag, don't run.

### 4. Report

```
Ready to push: NO — 2 blocking
  ✗ build no-drift  — output changed after build; commit the rebuilt bundle
  ✗ tests           — 1 failing (parser.test:42); see output above
  ✓ typecheck · ✓ lint · ✓ static-analysis
Advisory (CI won't fail, a reviewer will):
  ⚠ changelog       — no entry for this user-facing change
```
…or `Ready to push: YES — all gating checks green`.

## Notes

- **Honesty over green.** A check that couldn't run is **N-A / not run, with the reason** — never green
  by assumption. The whole value is trust.
- **No side effects.** Suggest fixes; leave them to the author. The one allowed write is the build
  (for the no-drift check); if it changed files, leave them — that *is* the fix.

---

## Why it's built this way (the lesson)

Two design rules worth copying into any "run-and-report" skill:

- **Discover, don't hardcode.** It reads the checks from the project, so it works across repos and
  doesn't rot when a command changes. Hardcoding tool names makes a skill brittle and
  project-specific.
- **Honest over green, no side effects.** The value of a gate is trust, so it never claims a check
  passed when it didn't run, and it never mutates your tree (beyond the build it must run to verify).
  A gate that occasionally lies green is worse than no gate.

See [../../best-practices/verification.md](../../best-practices/verification.md) and
[../../best-practices/git-discipline.md](../../best-practices/git-discipline.md).
