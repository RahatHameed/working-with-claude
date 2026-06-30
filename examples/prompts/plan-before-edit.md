# Prompt template: plan before edit

Use before any non-trivial change. Getting the plan out *first* makes a wrong approach cheap to catch
— a sentence to fix instead of a diff to revert.

## Template

```
Before changing anything, outline your approach for: <task>.

Tell me:
1. The files you'll touch and what changes in each.
2. The approach, and one alternative you considered + why you rejected it.
3. Anything you're unsure about or that needs a decision from me.

Don't edit yet — wait for my go-ahead.
```

## When to use

- Multi-file changes, refactors, anything touching shared/public APIs.
- Tasks where you're not 100% sure the model understood the requirement.

## Why it works

It separates *intent* from *execution*. You correct the plan (cheap) before any code is written
(expensive to review and undo). See
[../../workflows/new-feature.md](../../workflows/new-feature.md).
