# Workflow: writing tests

Tests are the verification mechanism that makes everything else trustworthy — and AI is good at
drafting them. Use that to convert "trust" problems into "check" problems.

The catch: a model that writes both the code *and* the tests will happily write tests that assert
whatever the code currently does. That's not verification, it's a mirror. The steps below are about
keeping the tests honest.

## Steps

1. **Point at what to test** and the existing test style to match. → 
   [writing-good-prompts](../prompting/writing-good-prompts.md)
2. **Ask for the cases, then the code.** Have it enumerate happy path + edge cases first; fill gaps
   before it writes.
3. **Run them.** A test that isn't run isn't a test. → [verification](../best-practices/verification.md)
4. **Check they actually fail when they should.** A test that passes against broken code is worse than
   none — break the code briefly and confirm it goes red.

## Prompt patterns

### 1. Cases first, code second

The single highest-value habit here. A list of cases is fast to read and fast to correct; a file of
tests is neither.

```
List the test cases you'd write for <function/behavior> — happy path, edge cases, error cases.
One line each: input → expected outcome. Don't write any test code yet.
```

Then you add what it missed (it usually misses the domain-specific ones — the empty-tenant, the
partially-migrated row, the timezone) and only then:

```
Write those cases as tests, following the exact style of <reference-test-file>: same framework,
naming, setup/teardown, and assertion style. One behavior per test.
```

### 2. Transfer conventions by pointing, not describing

Full template: [../examples/prompts/match-this-style.md](../examples/prompts/match-this-style.md).
A reference test file carries dozens of unwritten conventions — fixture style, how mocks are built,
naming, where the file goes — that you'd forget half of if you tried to spell them out.

### 3. Prove the tests can fail (the mutation check)

This is the step almost everyone skips, and it's the one that decides whether the suite is worth
anything.

```
For each new test: change the implementation to break exactly the behavior it covers, confirm that
test (and only that test) goes red, then revert. Report anything that stayed green — that test isn't
testing what it claims.
```

A test that stays green against broken code is worse than no test, because it buys false confidence.

### 4. Backfilling tests onto existing code

When you're adding tests to code you're about to change, you want *characterization* tests — they
pin down current behavior, bugs included.

```
Write characterization tests for <file>: capture what it does *today*, including anything that looks
wrong. Don't fix behavior. Where current behavior looks like a bug, add a comment marking it rather
than asserting the "correct" value.
```

That's the safety net for [refactoring safely](refactoring-safely.md).

### 5. Ask what's still uncovered

```
Given these tests, what behavior in <file> is still untested? Rank by risk — what would break in
production and not be caught here? Ignore coverage percentage; tell me about the gaps that matter.
```

Coverage numbers measure lines executed, not behavior verified. Ask about the gaps directly.

## Conventions worth writing down

Put these in your `CLAUDE.md` once and stop repeating them
([writing-claude-md](../guides/writing-claude-md.md)):

- **The commands.** How to run the whole suite, a single file, a single test. The model guesses badly
  here and guesses cost a round trip each time.
- **Where tests live** and how they're named (`tests/Unit/FooTest.php`, `foo.test.ts`, `test_foo.py`).
- **The framework and any house style** — table-driven vs. one-per-case, fixtures vs. factories, which
  assertion helpers to use.
- **What not to mock.** Most codebases have a line (e.g. "mock the HTTP client, never the database
  layer"); state it or the model will pick its own.
- **What counts as done** — e.g. "new behavior needs a test; bug fixes need a regression test."

## Guardrails

- Don't accept "the tests pass" without running them yourself.
- Watch for tests that assert the implementation rather than the behavior.
- **Reject tests that mirror the code.** If the assertion just restates what the function literally
  does line-for-line, it will never catch a regression — it'll be updated alongside the bug.
- **Watch for over-mocking.** A test where everything is mocked verifies that the mocks were called,
  not that the code works.
- **No sleeps, no shared mutable state, no test-order dependence.** These are how a suite becomes flaky
  and then ignored.
- **Never let a test hit real credentials or production services.** →
  [security-and-secrets](../best-practices/security-and-secrets.md)

## See also

- [Verification](../best-practices/verification.md)
- [Refactoring safely](refactoring-safely.md)
- [Match this style prompt template](../examples/prompts/match-this-style.md)
