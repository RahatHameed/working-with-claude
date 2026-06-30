# Workflow: writing tests

Tests are the verification mechanism that makes everything else trustworthy — and AI is good at
drafting them. Use that to convert "trust" problems into "check" problems.

## Steps

1. **Point at what to test** and the existing test style to match. → 
   [writing-good-prompts](../prompting/writing-good-prompts.md)
2. **Ask for the cases, then the code.** Have it enumerate happy path + edge cases first; fill gaps
   before it writes.
3. **Run them.** A test that isn't run isn't a test. → [verification](../best-practices/verification.md)
4. **Check they actually fail when they should.** A test that passes against broken code is worse than
   none — break the code briefly and confirm it goes red.

## Guardrails

- Don't accept "the tests pass" without running them yourself.
- Watch for tests that assert the implementation rather than the behavior.

> TODO: add your test conventions and framework-specific prompts.

## See also

- [Verification](../best-practices/verification.md)
- [Refactoring safely](refactoring-safely.md)
