# Example: skills

Annotated example skills you can read, copy, and adapt. Each is a real, copy-pasteable `SKILL.md`
(frontmatter + procedure) followed by a **"Why it's built this way"** note explaining the one design
lesson it teaches. They're stack-agnostic — adapt the commands to your project.

See the guide: [../../guides/building-skills.md](../../guides/building-skills.md).

## Files

| File | Lesson it teaches |
|---|---|
| [summarize-diff.md](summarize-diff.md) | **The minimal shape** — one clear procedure, no side effects. Start here. |
| [branch-review.md](branch-review.md) | **Mandatory-input preflight gate** — refuse to start until required inputs are present and confirmed; don't guess. |
| [fact-check-doc.md](fact-check-doc.md) | **Built-in verification** — every claim checked against source with a `file:line` citation before it ships. |
| [readiness-gate.md](readiness-gate.md) | **Discover-don't-hardcode + honest-over-green + no side effects** — for run-and-report skills. |

## The patterns, distilled

Across all four, the recurring design principles:

1. **Precise `description`** — say *what it does* **and** *when to use it*. The description is how the
   model decides to invoke the skill.
2. **Gate on mandatory inputs.** A soft "ask if missing" in a table is weaker than a hard preflight
   step that says *do not proceed until resolved*. ([branch-review](branch-review.md))
3. **Inferred ≠ confirmed.** Infer for convenience, but validate and confirm before acting on it.
4. **Bake in verification.** If the skill produces important/public output, make "verify against
   source" a step with an output, not a footnote. ([fact-check-doc](fact-check-doc.md))
5. **Discover, don't hardcode.** Read commands/rules from the project so the skill travels and doesn't
   rot. ([readiness-gate](readiness-gate.md))
6. **The skill assists; the human ships.** Skills that touch the outside world stop short of the
   irreversible action.

> These are generalized from real, in-use skills. The lessons came from things that actually went
> wrong on real work — a guessed base that reviewed the wrong commits, a confidently-wrong API name
> that nearly shipped, a check reported green that never ran.
