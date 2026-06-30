# Writing good prompts

The prompt is the interface. Most "the AI got it wrong" cases are really "the prompt was
underspecified." These principles are model-agnostic — they work for any capable LLM.

## The four levers

1. **Specificity** — say exactly what you want. "Add input validation to the signup form, rejecting
   empty email and passwords under 8 chars" beats "make the form better."
2. **Context** — give the relevant files, constraints, and conventions. Not all of them — the
   relevant ones. See [context-management](context-management.md).
3. **Examples** — show the shape of what you want (an existing function to match, a sample output).
   "Show, don't tell" applies to prompts.
4. **Constraints** — state what *not* to do, the must-haves, the boundaries ("don't change the public
   API", "match the existing test style").

## Patterns that work

- **State the goal, then the constraints, then the context.** Goal first so it knows where it's going.
- **Ask for a plan before a big change.** "Outline the approach before editing" catches wrong turns
  cheaply.
- **Point at a model to imitate.** "Write this the way `foo.py` does it" transfers conventions for
  free.
- **Make success checkable.** "Add a test that proves it" turns a trust problem into a verify problem.

## Patterns to avoid

> See [common-mistakes](common-mistakes.md) for the full list.

- Vague asks ("clean this up", "make it production-ready") with no definition of done.
- Dumping the whole repo and hoping it figures out what matters.
- Asking for facts it can't verify without giving it a way to check.

## Templates

Reusable prompt templates live in [../examples/prompts/](../examples/prompts/).

## See also

- [Context management](context-management.md)
- [Common mistakes](common-mistakes.md)
