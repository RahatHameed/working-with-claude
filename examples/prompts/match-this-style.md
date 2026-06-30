# Prompt template: match this style

Use when adding code to an existing codebase. Transfers the project's conventions for free by pointing
at an example instead of describing rules.

## Template

```
Implement <thing> the way <reference-file> does it.

Match its: structure, naming, error handling, and test style. Use the same helpers/abstractions it
uses — don't introduce new patterns or dependencies. Don't change any public API.

If you think a different approach is clearly better, say so first — don't just diverge silently.
```

## Variant — match the tests

```
Add tests for <thing>, following the exact style of <reference-test-file> (framework, naming, setup,
assertion style). Cover the happy path and the edge cases; make each test fail if the behavior breaks.
```

## Why it works

"Show, don't tell" applies to prompts. A reference file conveys dozens of unwritten conventions that
would take paragraphs to specify — and that you'd forget half of. The "say so first" clause keeps the
model from silently going its own way. See
[../../prompting/writing-good-prompts.md](../../prompting/writing-good-prompts.md).
