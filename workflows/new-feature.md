# Workflow: building a new feature

An end-to-end recipe for implementing a feature with AI assistance while staying in control.

The failure mode here isn't wrong code — it's *drift*. You ask for a feature, get 600 lines across
eleven files, and can no longer tell which parts you actually decided on. Every step below is about
keeping the unit of work small enough that you're still reviewing rather than skimming.

## Steps

1. **Frame the task.** State the goal, constraints, and the conventions to follow. Point at an
   existing feature to imitate. → [writing-good-prompts](../prompting/writing-good-prompts.md)
2. **Ask for a plan first.** Have the model outline the approach and the files it'll touch *before*
   editing. Cheap place to catch a wrong turn.
3. **Implement in small steps.** Prefer several focused changes over one giant diff.
4. **Verify as you go.** Add/run tests; run the app. Behavior is truth. →
   [verification](../best-practices/verification.md)
5. **Review the diff.** Read every hunk; watch for scope creep. →
   [git-discipline](../best-practices/git-discipline.md)
6. **Record state if unfinished.** Leave a `WORK_STATUS.md` breadcrumb so the next session resumes
   cleanly.

## The flow, with actual prompts

### 0. Start clean

New feature, new context. A session carrying yesterday's debugging will keep referencing the wrong
files. `/clear` (Claude Code) or a fresh session, then branch:

```
git switch -c feature/<short-name>
```

Committing a feature straight onto `main` removes your cheapest undo.

### 1. Frame it

Goal first, then constraints, then context — in that order, so the model knows where it's going before
it hears the rules.

```
Goal: <what the feature does, from the user's point of view>.
Done when: <the observable behavior that proves it works>.

Constraints:
- Follow the pattern in <reference-file> — same structure, naming, error handling.
- Don't change <public API / schema / config>.
- <perf, compat, or security constraint>

Context: <the 2-4 files that actually matter>.
```

"Done when" is the important line. Without it, "done" means "the model stopped typing."

### 2. Plan before edit

Full template: [../examples/prompts/plan-before-edit.md](../examples/prompts/plan-before-edit.md).

```
Before changing anything, outline your approach:
1. The files you'll touch and what changes in each.
2. The approach, plus one alternative you considered and why you rejected it.
3. Anything ambiguous that needs a decision from me.

Don't edit yet.
```

Read the file list first. If it names files you didn't expect, either the model misunderstood the task
or you underestimated it — both are worth knowing before any code exists. This is also where you catch
"I'll add a new helper layer" when you wanted three lines in an existing class.

### 3. Implement in slices

Drive it one reviewable slice at a time rather than asking for the whole feature at once:

```
Implement step <N> from the plan only — <the slice>. Stop there; don't move on to the next step.
```

Good slice boundaries: the model change, then the logic, then the wiring, then the surface. Each one
should be something you could commit on its own and describe in one line.

If a slice is going wrong, don't patch it — `git checkout -- <file>`, sharpen the prompt, and redo it.
Re-prompting from a clean state beats layering corrections onto a bad first draft.

### 4. Verify each slice

Behavior is truth; a passing description is not.

```
Run <test command> and show me the actual output. If anything fails, show the failure — don't
summarize it as "mostly passing".
```

Then run the app yourself on the real path. → [verification](../best-practices/verification.md)

### 5. Review the diff

```
git diff --stat        # did it touch what the plan said, and nothing else?
git diff               # read every hunk
```

Then use the model as a second reviewer, not the only one:

```
Review this diff against the original goal: <goal>. Flag anything that's out of scope, any behavior
change I didn't ask for, and anything that would break existing callers. Be specific — file:line.
```

→ [code-review-with-ai](../guides/code-review-with-ai.md)

### 6. Commit in the same slices you built

```
Stage and commit only the changes for <slice>, message format: <TICKET-ID Short description>.
Don't push.
```

Publishing is a human decision. → [git-discipline](../best-practices/git-discipline.md)

### 7. Leave a breadcrumb if it's unfinished

Conversation history doesn't survive a context reset; a file does. Keep it gitignored and local:

```markdown
# WORK_STATUS — <feature>
> Last updated: <date>

## Done
- <slice, and how it was verified>

## In progress
- <slice> — <exactly where it stopped, and what's blocking>

## Next
1. <the next concrete action>

## Decisions
- <choice made and why, so the next session doesn't relitigate it>
```

Write it *before* you run out of steam, not after. →
[context-management](../prompting/context-management.md)

## Guardrails

- **The plan is the contract.** If the diff touches files the plan didn't mention, ask why before
  reading further.
- **One feature per branch, one slice per commit.** "While I was in there" belongs in a separate commit.
- **Don't let it invent dependencies.** New packages, new abstractions, new config keys are decisions —
  they need your sign-off, not a mention in passing.
- **Unfinished and honest beats finished-looking.** A slice reported as done that was never run is the
  expensive kind of wrong.

## See also

- [Writing tests](writing-tests.md)
- [Refactoring safely](refactoring-safely.md)
- [Plan before edit prompt template](../examples/prompts/plan-before-edit.md)
