# Workflow: debugging

Using AI to find and fix a bug without chasing plausible-but-wrong theories.

Debugging is where the confident-wrong failure mode does the most damage. Ask "fix this bug" and you
will get *a* fix — fluent, well-argued, and aimed at whichever cause the model thought of first. The
whole workflow below exists to stop that: make it produce a diagnosis you can check before it produces
a patch you have to trust.

## Steps

1. **Give it the evidence.** Error message, stack trace, repro steps, the relevant file(s). Not the
   whole repo. → [context-management](../prompting/context-management.md)
2. **Ask for hypotheses, ranked.** "What could cause this, most likely first" beats "fix it."
3. **Reproduce before fixing.** A bug you can't reproduce is a theory. Get a failing test or a repro
   first.
4. **Fix the cause, not the symptom.** Make the model explain *why* the fix works.
5. **Verify the fix.** The repro now passes; nothing else broke. →
   [verification](../best-practices/verification.md)

## Prompt patterns

### 1. Diagnose before you fix

The opening move, every time. Full template:
[../examples/prompts/bug-hypotheses.md](../examples/prompts/bug-hypotheses.md).

```
Bug: <expected vs actual>.
Error / symptom:
<paste stack trace or observed behavior>
Repro: <steps, if known>
Relevant code: <file(s)>

List the likely causes, most probable first. For each: the mechanism (why it would produce *this*
symptom) and the cheapest way to confirm or rule it out. Don't fix anything yet.
```

The "mechanism" clause is what earns its keep — a cause that can't explain the exact symptom you're
seeing gets eliminated on the spot, by you, for free.

### 2. Force it to check its own theory against the code

The first confident explanation is a guess dressed as a conclusion. Make it go read.

```
Take hypothesis <N>. Go read the actual code path and tell me whether it holds up. Quote the
file:line that supports or refutes it. If the code doesn't support it, say so and drop it — don't
rationalize it into fitting.
```

### 3. Narrow it down when there's no stack trace

For "it's wrong somewhere in here" bugs, bisect the *data*, not just the commits.

```
This produces <wrong output> instead of <expected>, with no error. Walk the value of <var/input>
through <entry point> to <output>, and tell me at which step it stops matching what I expect.
Add temporary logging/asserts at those boundaries if that's the fastest way to find out.
```

If the bug appeared recently, `git bisect` beats any amount of reasoning — ask for the bisect
commands, run them yourself, and hand back the offending commit.

### 4. Prove the cause before accepting the fix

```
Write the smallest failing test that reproduces this. Confirm it fails for the reason we think
(not some unrelated reason), then fix the cause and show me the test going green.
```

### 5. When the fix doesn't work

Don't let it stack guesses on top of a wrong model of the bug. Reset instead.

```
That didn't fix it — <what actually happened>. Before trying anything else: what does this new
result tell us about which hypotheses are now ruled out? Re-rank what's left, then pick the next
check. Don't re-try a variation of the last fix.
```

### 6. Explain the cause, not just the diff

Before you commit, close the loop:

```
Explain the root cause in two sentences: why the bug happened, and why this change prevents it.
If there are other places in the codebase with the same mistake, list them.
```

That last clause finds the sibling bugs — the same mistake usually got copy-pasted.

## Guardrails

- Don't accept the first confident explanation — ask it to check the theory against the actual code.
- A fix without a reproduction is unverified.
- **Two failed fixes = stop patching, restart the diagnosis.** Three rounds of "try this instead" is a
  signal the model's mental picture of the bug is wrong. Clear the context, re-state the evidence, and
  ask for hypotheses again.
- **Beware the fix that makes the symptom disappear.** A null check that silences a crash may be hiding
  the real bug one layer up. Ask "why was it null?"
- **Don't paste secrets into the evidence dump.** Scrub tokens, keys, and customer data out of logs and
  stack traces first. → [security-and-secrets](../best-practices/security-and-secrets.md)

## See also

- [Verification](../best-practices/verification.md)
- [Writing tests](writing-tests.md)
- [Bug hypotheses prompt template](../examples/prompts/bug-hypotheses.md)
