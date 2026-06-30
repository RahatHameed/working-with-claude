# Workflow: building a new feature

An end-to-end recipe for implementing a feature with AI assistance while staying in control.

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

> TODO: turn your real feature-building flow into concrete prompts/commands.

## See also

- [Writing tests](writing-tests.md)
- [Refactoring safely](refactoring-safely.md)
