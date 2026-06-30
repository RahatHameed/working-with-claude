# Using subagents

A **subagent** is a separate Claude instance you delegate a chunk of work to. It runs with its own
context and returns only its conclusion — keeping the file dumps and dead-ends out of your main
session.

## Why delegate

- **Context economy** — a broad search reads dozens of files; you only want the answer. Let the
  subagent absorb the noise and hand back the signal. See
  [context-management](../prompting/context-management.md).
- **Parallelism** — fan out independent pieces of work and run them concurrently.
- **Specialization** — use a read-only explorer for searching, a planner for design, a reviewer for
  critique.

## When it helps

- "Where/how is X done across the codebase?" — broad, multi-file search.
- Independent tasks that don't depend on each other (run them in parallel).
- A focused second opinion (review, verify a claim) without polluting your main thread.

## When it doesn't

- Small, single-file lookups you can do directly — delegation has overhead.
- Tightly coupled steps where each depends on the previous one's result.

## Tips

> TODO: add your own patterns.

- Give the subagent a **self-contained brief** — it doesn't share your conversation.
- Ask for a **structured conclusion**, not a transcript.
- For parallel work, launch them together so they actually run concurrently.

## See also

- [Context management](../prompting/context-management.md)
- [Building skills](building-skills.md)
