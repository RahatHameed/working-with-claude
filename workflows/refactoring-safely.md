# Workflow: refactoring safely

Refactoring is where AI's breadth helps most and hurts most — it can change many files fast, including
ones you didn't mean to.

## Steps

1. **Have a safety net first.** Tests covering the behavior you're about to change. If they don't
   exist, [write them](writing-tests.md) before refactoring.
2. **State the invariant.** "Behavior must not change; only structure." Make it explicit.
3. **Scope it tightly.** Name the files/pattern in scope. Guard against scope creep into unrelated
   code. → [git-discipline](../best-practices/git-discipline.md)
4. **Refactor in reviewable chunks.** One transformation at a time, each verifiable.
5. **Verify behavior is unchanged.** Tests green before and after; diff reviewed hunk by hunk. →
   [verification](../best-practices/verification.md)

## Guardrails

- No new behavior sneaking in under "refactor."
- For repetitive multi-site transforms, isolate parallel edits so they don't collide.

> TODO: add your refactor prompts and any tooling you lean on.

## See also

- [Writing tests](writing-tests.md)
- [Code review with AI](../guides/code-review-with-ai.md)
