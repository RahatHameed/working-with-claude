# Workflow: refactoring safely

Refactoring is where AI's breadth helps most and hurts most — it can change many files fast, including
ones you didn't mean to.

The asymmetry to keep in mind: a refactor's *value* is that behavior stays identical, and its *risk* is
that behavior quietly didn't. Everything below is a way of making that check cheap enough that you
actually do it.

## Steps

1. **Have a safety net first.** Tests covering the behavior you're about to change. If they don't
   exist, [write them](writing-tests.md) before refactoring.
2. **State the invariant.** "Behavior must not change; only structure." Make it explicit.
3. **Scope it tightly.** Name the files/pattern in scope. Guard against scope creep into unrelated
   code. → [git-discipline](../best-practices/git-discipline.md)
4. **Refactor in reviewable chunks.** One transformation at a time, each verifiable.
5. **Verify behavior is unchanged.** Tests green before and after; diff reviewed hunk by hunk. →
   [verification](../best-practices/verification.md)

## Prompt patterns

### 1. Establish the net (and record it)

Before touching anything, capture the green baseline — you need to know the suite passed *before* you
started, or "was that already failing?" will eat your afternoon.

```
Run <test command> and save the full output to a file. Report the pass/fail counts. Don't change
any code.
```

No coverage on the code you're about to move? Write characterization tests first — see
[writing-tests](writing-tests.md#4-backfilling-tests-onto-existing-code).

### 2. Scope the change before making it

```
Find every place that <pattern — e.g. calls Foo::bar(), constructs a Baz directly, reads the
LEGACY_FLAG env var>. List them as file:line with one line of context each. Don't change anything.

Then tell me which are genuinely the same case and which are exceptions that need different handling.
```

That second paragraph is the one that saves you. A blind find-and-replace over 40 call sites is
usually 37 identical cases and 3 that were subtly different — and the model will happily flatten all
40 unless you make it look for the exceptions first.

### 3. State the invariant every time

```
Refactor <scope>: <the transformation>.

Behavior must not change — this is structure only. Specifically:
- No changes to the public API, signatures, or return shapes.
- No "while I'm here" improvements, renames, or reformatting outside the scope.
- If you find a bug while doing this, tell me about it — do NOT fix it in this change.

Files in scope: <explicit list>. Touch nothing else.
```

The bug clause matters. Bug fixes smuggled into a refactor are how a "no behavior change" commit
changes behavior, and they're invisible in review because everything looks like churn.

### 4. Go one transformation at a time

```
Do transformation 1 only: <the single change>, in <file(s)>. Stop there.
```

Then run the suite, then commit. A twelve-file refactor as one commit is unreviewable and
unbisectable; as six commits it's both.

### 5. Verify the invariant, don't just re-run the tests

Green tests prove the *covered* behavior didn't change. Add a second angle:

```
Compare the before/after of <file>. For each hunk, tell me whether it's a pure structural change or
whether it could alter behavior in any input case — including error paths, null/empty inputs, and
ordering. Flag anything you can't prove is behavior-preserving.
```

For a big mechanical sweep, a diff of the *output* beats a diff of the code: run the same input
through both versions and compare, or capture golden files before and after.

### 6. Ask what got missed

```
I refactored <pattern> across the codebase. Search for any remaining occurrences, including ones
that don't match the exact pattern — string references, config, docs, comments, dynamic calls, and
tests. List anything still pointing at the old shape.
```

Dynamic call sites and string-based references are the classic survivors of a rename.

## Tooling that carries the weight

- **Deterministic transforms beat the model.** For a pure mechanical change — a rename, a signature
  change, an import move — your IDE's refactor, an AST rewriter (`ast-grep`, `comby`, `jscodeshift`),
  or the language's own tooling is exact and reviewable. Use the model to *find* the sites and handle
  the exceptions; use the tool to do the sweep. A regex or an LLM doing what an AST tool can do is a
  choice to accept avoidable errors.
- **`git diff --stat` as a scope alarm.** Run it after every chunk. A file you didn't name appearing in
  the list is a stop-and-look, not a shrug.
- **Commit per transformation**, so `git bisect` can find the one that broke things and `git revert`
  can undo exactly that one.
- **Formatters last, in their own commit.** Never let reformatting share a commit with a logic change —
  it hides the logic change in a wall of whitespace. A format-on-edit hook keeps this automatic:
  [../examples/hooks/format-changed-file.sh](../examples/hooks/format-changed-file.sh).
- **Isolate parallel work.** If you're running multiple agents over disjoint parts of a sweep, give
  each its own git worktree so their edits can't collide mid-write. →
  [using-subagents](../guides/using-subagents.md)
- **A protected-path hook** for the files that must not be touched during a sweep:
  [../examples/hooks/block-protected-path.sh](../examples/hooks/block-protected-path.sh).

## Guardrails

- No new behavior sneaking in under "refactor."
- For repetitive multi-site transforms, isolate parallel edits so they don't collide.
- **No safety net, no refactor.** Untested code gets characterization tests first, or you're not
  refactoring — you're rewriting and hoping.
- **Test changes are a red flag.** If a "behavior-preserving" refactor required editing assertions, one
  of two things is true: the tests asserted implementation details, or the behavior changed. Find out
  which before continuing.
- **Deleting code needs the same proof as changing it.** "This looks unused" is a hypothesis; a search
  including dynamic and string references is the check.
- **Stop when it grows.** A refactor that keeps discovering more to fix should be split into a landed
  chunk plus a note, not carried until it's too big to review.

## See also

- [Writing tests](writing-tests.md)
- [Code review with AI](../guides/code-review-with-ai.md)
- [Git discipline](../best-practices/git-discipline.md)
