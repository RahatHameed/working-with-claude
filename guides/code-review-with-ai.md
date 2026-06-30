# Code review with AI

LLMs are strong reviewers *and* strong at producing code that needs reviewing. Use them on both
sides — but keep a human as the final gate.

## Reviewing AI-generated code (yours)

Treat every diff like a pull request from a fast junior:

- **Read it, don't rubber-stamp.** The failure mode is plausible-but-subtly-wrong.
- **Run it.** Tests, the actual app — behavior is truth. See
  [verification](../best-practices/verification.md).
- **Check the risky bits first** — API calls, edge cases, error handling, anything security/data
  sensitive.

## Using AI to review code (any)

- Ask for a focused review at a chosen depth ("find correctness bugs" vs. "broad cleanup pass").
- Have it **verify its own findings adversarially** — a claimed bug it can't reproduce is a candidate,
  not a fact.
- Separate **correctness bugs** from **style/cleanup** so you can triage.

## Guardrails

- A review finding is a hypothesis until verified. Don't auto-apply.
- Don't let a review pass silently expand scope into a refactor.

> TODO: document the review workflow / commands you use, and how you triage findings.

## See also

- [Verification](../best-practices/verification.md)
- [Workflows: refactoring safely](../workflows/refactoring-safely.md)
