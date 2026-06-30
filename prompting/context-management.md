# Context management

The context window is finite and shared by everything: your prompt, the files read, the whole
conversation. Managing it well is one of the highest-leverage skills in LLM-assisted development.

## The core idea: relevant, not maximal

More context is **not** better. Irrelevant files:
- dilute the model's attention (the signal you care about competes with noise),
- cost tokens (and money / latency),
- push useful content out when the window fills.

> Give the model what it needs for *this* task, and little else.

## Techniques

- **Split big docs into per-topic files.** Let the model load only the section relevant to the task
  instead of one giant document. (This is exactly why a good `CLAUDE.md` guide is split — see
  [writing-claude-md](../guides/writing-claude-md.md).)
- **Clear context between unrelated tasks.** Starting a new task on a stale context carries baggage.
  Use `/clear` (Claude Code) or a fresh session.
- **Scope your asks.** Point at the specific files/functions rather than "look at everything."
- **Delegate big searches to a subagent** so the file dumps stay out of your main context — you get
  the conclusion, not the raw output. See [using-subagents](../guides/using-subagents.md).
- **Persist state to files, not to the conversation.** A `WORK_STATUS.md` survives context resets;
  conversation history doesn't.

## Signs you have a context problem

- The model "forgets" something you told it earlier (it scrolled out of the window).
- Answers get vaguer or start contradicting earlier ones.
- It references the wrong file because several similar ones are loaded.

## See also

- [The mental model](../getting-started/01-mental-model.md)
- [Using subagents](../guides/using-subagents.md)
