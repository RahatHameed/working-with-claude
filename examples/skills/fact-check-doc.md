---
name: fact-check-doc
description: Verify every factual claim in a doc, README, blog post, or changelog against the source before it ships — API names, signatures, versions, and capability claims. Use before publishing anything technical, to stop a confidently-wrong claim from going out under your name.
---

# Fact-Check Doc

The teaching point of this example is **built-in verification**: the skill treats prose like code — no
claim is allowed into the final text unless it's been checked against source. A smooth sentence with a
wrong method name is worse than an awkward correct one, because it doesn't *look* wrong.

## Inputs

| Input | Required | Notes |
|---|---|---|
| **Document** | Mandatory | The file (or text) to check. |
| **Source of truth** | Mandatory | The repo / files the claims must match. Claims are verified *against these*, not from memory. |

## Process

### 0. Preflight — confirm the document and its source

Don't fact-check from memory. Confirm both the document and the source-of-truth location before
starting; if either is missing, ask. (Verification with nothing to verify against is theatre.)

### 1. Extract the claims

List every checkable claim: API/method/interface names, signatures, config keys, commands, version
numbers, and capability statements ("it exports X", "it streams Y").

### 2. Verify each against source

For each claim, find it in the source and mark:

- **✓ Confirmed** — quote the `file:line` it's verified against.
- **✗ Wrong** — the doc says X, the source says Y. Correct it.
- **? Unverifiable** — not found in source. **Cut it or flag it — never ship it confidently.**

Specific failure modes to hunt for:
- **Invented / stale API surface** — a method/interface/flag that doesn't exist or changed.
- **Wrong version / supported line** — read it from the manifest, don't guess.
- **Capability overclaim** — especially security/data-adjacent. Match the code exactly; **understate**,
  never round up.

### 3. Report

```
## Fact-check — <doc>
✓ Confirmed: <n>   ✗ Wrong: <n>   ? Unverifiable: <n>

### Corrections needed
- "<quoted claim>" — source says <X> (<file:line>). Suggested fix: <...>

### Cut or substantiate
- "<quoted claim>" — not found in source.
```

## Notes

- **Verify over fluent.** When you can't confirm a claim from source, cut it or flag it.
- **Lead with safety.** For security/data claims, match the code exactly and put any caveat *before*
  the example, not as a footnote.
- It **reports**; the human applies the fixes and publishes.

---

## Why it's built this way (the lesson)

The whole skill exists because an LLM's default failure mode is the **confident wrong claim**. The
design forces verification to be a *step with an output* (✓/✗/? per claim, each with a `file:line`
citation) rather than a vibe. That citation requirement is what makes the result trustworthy and
spot-checkable.

Note it also **assists but doesn't ship** — it surfaces corrections; a human applies them and presses
publish. See [../../best-practices/verification.md](../../best-practices/verification.md).
