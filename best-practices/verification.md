# Verification — the most important habit

If you remember one thing from this whole handbook: **verify, don't trust.** An LLM's default failure
mode is to be *confidently wrong* — a fluent sentence with a method name that doesn't exist, a version
that's off, a capability the code doesn't actually have. A smooth wrong answer is worse than an awkward
correct one, because it doesn't *look* wrong.

## The rule

> When you can't confirm a claim from source, cut it or flag it — never ship it confidently.

This applies to code *and* to prose. The same "don't invent API names" discipline you'd apply to a
function applies to a sentence in a blog post or a doc.

## How to verify, by claim type

| Claim | How to verify |
|---|---|
| An API/method/signature exists | Read the actual source file — don't describe what you haven't read |
| Code works | Run it. Tests, the app, the command — behavior is ground truth |
| A version / supported line | Read it from `composer.json` / `package.json` / the tag — don't guess |
| A capability ("it exports X") | Match the code exactly; **understate**, never round up |
| A fact past the model's cutoff | Get a source (web, tool, the user) — don't answer from memory |

## Make verification cheap by design

- **Ask for tests.** "Add a test that proves it" converts trust into a check you can run.
- **Demand source citations.** Have the model state *where* each claim comes from so you can spot-check.
- **Adversarial self-review.** Ask it to try to *refute* its own finding; default to "unproven" when
  uncertain.
- **Lead with safety on sensitive claims.** For anything security/data-adjacent, put the caveat
  *before* the example, and match the code's real behavior exactly.

## Anti-patterns

- Accepting an invented-but-plausible API name because it sounds right.
- Shipping a capability claim that "rounds up" what the code does.
- Treating "the tests pass" as "I ran the tests" when you didn't.
- Reporting something as done when a step was skipped — say what was skipped.

## Why this is the repo's core theme

Every other technique (good prompts, context economy, skills) makes the model *faster*. Verification is
what makes its output *trustworthy*. Speed without verification just ships wrong answers faster.

## See also

- [Common mistakes](../prompting/common-mistakes.md)
- [Code review with AI](../guides/code-review-with-ai.md)
