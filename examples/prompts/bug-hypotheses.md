# Prompt template: bug hypotheses

Use at the start of debugging. Gets ranked theories grounded in evidence instead of the model jumping
to the first plausible fix.

## Template

```
Bug: <what's wrong / expected vs actual>.
Error / symptom:
<paste error message, stack trace, or observed behavior>
Repro: <steps, if known>
Relevant code: <file(s) — not the whole repo>

List the likely causes, most probable first. For each: the mechanism (why it would produce this
symptom) and how to confirm or rule it out. Don't fix anything yet — I want the diagnosis first.
```

## Follow-up (after you pick a hypothesis)

```
Let's confirm hypothesis <N>. Write the smallest repro / failing test that would prove it, then we fix
the cause (not the symptom).
```

## Why it works

"Fix this bug" invites a confident patch for the wrong cause. Asking for *ranked hypotheses with
mechanisms* surfaces the model's reasoning so you can steer it, and "confirm before fixing" enforces a
reproduction. See [../../workflows/debugging.md](../../workflows/debugging.md).
