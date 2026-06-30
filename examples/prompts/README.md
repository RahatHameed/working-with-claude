# Example: prompt templates

Reusable prompt templates for recurring tasks. Copy one, fill in the `<angle-bracket>` blanks, and
send it. Each file explains *why* the template is shaped the way it is.

See the guide: [../../prompting/writing-good-prompts.md](../../prompting/writing-good-prompts.md).

## Files

| File | Use it when |
|---|---|
| [plan-before-edit.md](plan-before-edit.md) | Starting any non-trivial change — get the approach out before code. |
| [verify-this-claim.md](verify-this-claim.md) | An answer's correctness matters and you can't eyeball it. |
| [bug-hypotheses.md](bug-hypotheses.md) | Beginning to debug — want ranked causes, not a guessed fix. |
| [match-this-style.md](match-this-style.md) | Adding code to an existing codebase — transfer its conventions. |

## The levers these pull

Every template leans on the same four levers from
[writing-good-prompts](../../prompting/writing-good-prompts.md):

1. **Specificity** — say exactly what you want and what "done" looks like.
2. **Context** — give the relevant files, not the whole repo.
3. **Examples** — point at a reference to imitate ("show, don't tell").
4. **Constraints** — state the boundaries ("don't change the public API", "don't fix yet").

And two recurring guardrails:
- **Make success checkable** — ask for a test, a citation, a repro.
- **Surface reasoning before action** — "plan first", "hypotheses first", "say so before diverging" —
  so you steer the cheap part, not the expensive one.
