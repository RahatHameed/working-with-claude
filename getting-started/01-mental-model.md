# The mental model

Before any technique, get the model of the tool right. Most frustration comes from expecting an LLM
to behave like a compiler or a search engine. It is neither.

## What an LLM actually is

- A **next-token predictor** trained on huge text corpora. It produces *plausible* output, not
  *verified* output. Plausible and correct overlap a lot — but not always, and the gaps are where you
  get burned.
- **Non-deterministic.** The same prompt can give different answers. Don't expect reproducibility;
  expect a *distribution* of answers.
- **Has a knowledge cutoff.** It doesn't know about anything after its training date unless you give
  it that information (via context, web search, or tools).
- **Has no memory between sessions** except what you persist (files, `CLAUDE.md`, work-status notes).

## Context window — the single most important concept

> TODO: explain tokens, the finite window, what "in context" means, why irrelevant context hurts.

- Everything the model "knows" right now lives in its **context window** — your prompt, the files
  it read, the conversation so far.
- It is **finite**. When it fills, older content is summarized or dropped.
- More context is **not** better. Irrelevant files dilute attention and cost tokens. See
  [context-management](../prompting/context-management.md).

## What this implies for how you work

- **Verify everything that matters** → [verification](../best-practices/verification.md).
- **Be specific** — it can't read your mind, only your prompt.
- **Give it the right context, not all the context.**
- **Treat output as a draft from a fast, confident junior** — useful, fast, occasionally wrong with
  total conviction.

## See also

- [When to use AI](03-when-to-use-ai.md)
- [Common mistakes](../prompting/common-mistakes.md)
