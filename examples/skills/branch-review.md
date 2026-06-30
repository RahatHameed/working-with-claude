---
name: branch-review
description: Review a feature branch against its acceptance criteria and the project's conventions, then produce paste-ready feedback. Use when reviewing a teammate's branch (or self-reviewing before requesting review). Validates the diff base, traces each acceptance criterion to evidence, and reports a clear verdict.
---

# Branch Review

Assists a human reviewer; it does not replace them. The teaching point of this example is the
**mandatory-input preflight gate** — the skill refuses to start until the inputs it needs are present
and confirmed, instead of guessing at a branch, a base, or the acceptance criteria.

## Inputs

| Input | Required | If missing |
|---|---|---|
| **Feature branch** | Mandatory | Ask. **Don't assume `HEAD`** — it's often `origin/<branch>`, not checked out. |
| **Acceptance criteria** | Mandatory | Ask — clean code that doesn't meet the ACs is still "changes requested". |
| **Base ref** | Inferred, then **confirmed** | Infer from the branch name; validate it exists and is an ancestor; confirm on any override. |
| **Output format** | Optional | Default: markdown. |

## Process

### 0. Preflight gate — confirm mandatory inputs before reviewing

Before any review work: confirm **Feature branch** and **Acceptance criteria** are present. Infer the
**base** from the branch, then **validate** it (`git rev-parse --verify`, `git merge-base`) and
**confirm** it — an inferred value is a candidate, not a confirmed one. If any mandatory input is
missing or the base can't be validated, ask via the host's question mechanism and **do not review
until resolved.** Don't guess a branch, a base, or the criteria.

### 1. Trace the acceptance criteria

For **each** AC, mark **Met / Partial / Not met / Not verifiable here** with evidence (`file:line` or
commit). This is the heart of the review.

### 2. Find issues

Review the diff for correctness bugs and for convention violations (read the project's rules from its
`CLAUDE.md` / guide — don't hardcode them).

### 3. Verify before reporting

Confirm every candidate finding against the source — quote the line, check the failure is reachable,
discard what you can't substantiate. Don't inflate.

### 4. Report

```
## Review — <branch> (<N> commits, base <base>)
Verdict: Approve | Changes requested

### Acceptance criteria
1. <AC> — Met | Partial | Not met (<file:line / commit>)

### Blocking
- [<rule>] <file>:<line> — <what + why>. Fix: <suggestion>

### Non-blocking
- ...
```

## Notes

- **Don't assume `HEAD`.** The branch under review is frequently not the one checked out.
- **Severity discipline:** blocking = a missed AC or a real correctness/security defect. Don't inflate.

---

## Why it's built this way (the lesson)

The **preflight gate (step 0)** is the point. A skill that "asks if something's missing" buried in a
table is *soft* — the model may start anyway. Promoting it to an explicit first step with a hard
**"do not proceed until resolved"** makes it a real gate.

Two reinforcing details:
- **Inferred ≠ confirmed.** The base is inferred for convenience but *validated and confirmed* before
  use — guessing a base silently changes what's reviewed.
- **Don't assume `HEAD`.** A concrete, real-world default-that's-usually-wrong, called out explicitly.

See [../../guides/building-skills.md](../../guides/building-skills.md) and
[../../prompting/writing-good-prompts.md](../../prompting/writing-good-prompts.md).
