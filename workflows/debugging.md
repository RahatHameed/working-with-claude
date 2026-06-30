# Workflow: debugging

Using AI to find and fix a bug without chasing plausible-but-wrong theories.

## Steps

1. **Give it the evidence.** Error message, stack trace, repro steps, the relevant file(s). Not the
   whole repo. → [context-management](../prompting/context-management.md)
2. **Ask for hypotheses, ranked.** "What could cause this, most likely first" beats "fix it."
3. **Reproduce before fixing.** A bug you can't reproduce is a theory. Get a failing test or a repro
   first.
4. **Fix the cause, not the symptom.** Make the model explain *why* the fix works.
5. **Verify the fix.** The repro now passes; nothing else broke. →
   [verification](../best-practices/verification.md)

## Guardrails

- Don't accept the first confident explanation — ask it to check the theory against the actual code.
- A fix without a reproduction is unverified.

> TODO: add your debugging prompt patterns.

## See also

- [Verification](../best-practices/verification.md)
- [Writing tests](writing-tests.md)
