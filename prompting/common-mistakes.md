# Common mistakes

The recurring ways LLM-assisted development goes wrong — and the fix for each.

| Mistake | Why it hurts | Fix |
|---|---|---|
| **Vague asks** ("clean this up") | No definition of done; you get something, not the right thing | State the goal, constraints, and how to check it |
| **Over-trusting output** | Confident-wrong answers ship to prod | [Verify](../best-practices/verification.md) anything that matters |
| **Dumping the whole repo** | Dilutes attention, fills the window | Give relevant context only ([context-management](context-management.md)) |
| **Asking for facts it can't verify** | It invents plausible answers | Provide sources / tools, or do it yourself |
| **No verification step** | You can't trust what you can't check | Ask for a test; run it |
| **Accepting invented API names** | Method/signature doesn't exist | Check against source before using |
| **One giant session for everything** | Context bloat, cross-task confusion | `/clear` between unrelated tasks |
| **Letting it push / delete unprompted** | Irreversible mistakes | Keep a human gate on destructive/outward actions ([git-discipline](../best-practices/git-discipline.md)) |
| **Rubber-stamping diffs** | Subtle bugs slip through | Read the diff like a code review |
| **Re-explaining the same rules each session** | Wasted effort, inconsistency | Codify them in [CLAUDE.md](../guides/writing-claude-md.md) |

## The meta-mistake

Treating the LLM as an oracle instead of a fast, fallible collaborator. It drafts; you decide.

## See also

- [Verification](../best-practices/verification.md)
- [Writing good prompts](writing-good-prompts.md)
