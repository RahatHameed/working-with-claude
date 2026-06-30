# Prompt template: verify this claim

Use whenever an answer's correctness matters and you can't eyeball it. Forces the model to ground a
claim in source rather than produce a plausible guess.

## Template

```
Verify this claim against the actual source: <claim>.

- Find it in the code and quote the exact file:line.
- If it's correct, say so and cite where.
- If it's wrong, tell me what the source actually says.
- If you can't find it in the source, say "unverifiable" — do NOT guess or fill it in.

Don't paraphrase from memory; only report what you can point to in the code.
```

## Variant — verify a whole doc

```
Go through <file> and check every factual claim (API names, signatures, versions, behavior) against
the source. For each: ✓ confirmed (file:line) / ✗ wrong (what source says) / ? unverifiable.
List the ✗ and ? items with suggested fixes. Don't ship anything you can't cite.
```

## Why it works

An LLM's default failure is the confident-wrong answer. Requiring a `file:line` citation turns "trust
me" into something you can spot-check, and the explicit "say unverifiable" escape hatch stops it
inventing. This is the prompt-level version of
[../../best-practices/verification.md](../../best-practices/verification.md); the skill version is
[../skills/fact-check-doc.md](../skills/fact-check-doc.md).
