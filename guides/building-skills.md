# Building skills

A **skill** packages a repeatable workflow into something Claude can invoke on demand (`/skill-name`)
or trigger automatically. Where `CLAUDE.md` holds *rules*, a skill holds a *procedure* — "when I ask
for X, do these steps, in this order, with these guardrails."

## When to write one

- You've explained the same multi-step workflow more than twice.
- The workflow has guardrails that are easy to forget (verify before drafting, check scope, etc.).
- You want consistency across sessions and teammates.

## Anatomy

> TODO: expand with your own conventions.

- **Frontmatter** — `name` and a precise `description` (what it does + *when to use it*; the
  description is how the model decides to invoke it).
- **Body** — the procedure: inputs to collect, steps in order, notes/guardrails.

## Lessons from real skills

- **Gate on mandatory inputs.** Add an explicit preflight step that confirms required inputs before
  doing work — don't let it guess at a version, a target, or who reviews. (A soft "ask if missing" in
  a table is weaker than a hard "do not proceed until resolved" first step.)
- **Bake in verification.** If the skill produces public/important output, make "verify every claim
  against source" a first-class step, not a footnote.
- **Separate scope from execution.** Let the human choose what's in scope; then apply exactly that and
  check each item off so nothing is silently dropped.
- **The skill assists; the human ships.** Skills that touch the outside world should stop short of the
  irreversible action.

## Examples

Annotated example skills live in [../examples/skills/](../examples/skills/).

## See also

- [Writing a CLAUDE.md](writing-claude-md.md)
- [Using subagents](using-subagents.md)
