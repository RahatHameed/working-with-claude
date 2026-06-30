# When to use AI (and when not to)

LLM assistance is a power tool, not a universal solvent. Knowing the boundary saves time and avoids
costly mistakes.

## Great fits

- **Boilerplate & scaffolding** — tests, config, repetitive structure.
- **Explaining unfamiliar code** — a fast guided tour of a codebase.
- **Search across many files** — "where is X handled?" beats grep when you don't know the term.
- **First drafts** — code, docs, commit messages — that you then refine.
- **Mechanical transforms** — rename, reshape, migrate a known pattern across many sites.

## Use with care (verify hard)

- **API/library specifics** — exact method names, signatures, version behavior. It will invent
  plausible-but-wrong names. Always check against source → [verification](../best-practices/verification.md).
- **Anything security- or data-sensitive** — never overclaim what code does; match it exactly.
- **Architecture decisions** — useful as a sounding board, but you own the call.

## Poor fits

- **Ground-truth facts it can't verify** — live system state, your private data, anything past its
  cutoff without giving it the info.
- **Tasks where you can't check the output** — if you can't verify it, you can't trust it.
- **High-stakes one-shot actions** — irreversible deletes, production changes — keep a human gate.

## The test

> Can I cheaply verify this output? If yes, AI is probably a good fit. If no, either make it
> verifiable (write a test, ask for sources) or do it yourself.

## See also

- [The mental model](01-mental-model.md)
- [Verification](../best-practices/verification.md)
