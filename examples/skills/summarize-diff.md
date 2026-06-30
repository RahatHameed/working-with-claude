---
name: summarize-diff
description: Summarize the current branch's changes into a short, reviewer-friendly overview — what changed, why, and what to look at first. Use before requesting review or writing a PR description, to turn a raw diff into a digestible summary.
---

# Summarize Diff

The simplest useful shape of a skill: **one clear procedure, no side effects.** It reads the diff and
produces a summary — it does not edit, stage, commit, or push.

## Inputs

- **Diff scope** (optional): the range to summarize. Default = current branch vs its upstream
  (`@{upstream}`), else the repo default branch.

## Process

1. **Resolve the scope.** Determine the base; state it before summarizing so the reader knows what's
   included.
2. **Read the diff.** `git diff <base>...HEAD --stat` for the shape, then the actual hunks for detail.
3. **Group by intent**, not by file — "added validation", "refactored the parser", "new tests" — so a
   reader sees the *why*, not just the *what*.
4. **Flag what to review first** — the riskiest or least obvious change.

## Output

```
## Summary — <base>..HEAD (<N> files)
<one-paragraph what & why>

### Changes
- <intent>: <files/areas> — <one line>
- ...

### Look at first
- <the riskiest/subtlest change and why>
```

## Notes

- **No side effects.** Read and report only.
- State the base explicitly — a summary of the wrong range is worse than none.

---

## Why it's built this way (the lesson)

This is the **minimum viable skill**: a precise `description` (what + *when to use*), one optional
input, a short ordered procedure, and a fixed output shape. Two habits to copy even at this size:

- **Group by intent, not by file** — that's the judgment a skill adds over raw `git diff`.
- **Declare the scope before acting** — every skill that operates on a range should say what range, so
  the output is trustworthy.

Start every new skill here and only add structure (preflight gates, verification) when the task earns
it. See [../../guides/building-skills.md](../../guides/building-skills.md).
