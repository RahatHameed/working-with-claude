# Glossary

Plain-language definitions of the terms used across this handbook.

- **Token** — the unit an LLM reads/writes in (roughly a word-piece). Context size and cost are
  measured in tokens.
- **Context window** — everything the model can "see" right now: your prompt, files read, conversation
  so far. Finite. See [context-management](../prompting/context-management.md).
- **Prompt** — the instruction(s) you give the model. The main interface; quality in = quality out.
- **System prompt** — the standing instructions that shape the model's behavior for a whole session.
- **Knowledge cutoff** — the date after which the model has no built-in knowledge. Newer info must be
  supplied (context, web, tools).
- **Hallucination** — confident, plausible, *wrong* output. The core reason to
  [verify](../best-practices/verification.md).
- **CLAUDE.md** — a file of project/personal instructions loaded automatically each session.
  See [writing-claude-md](../guides/writing-claude-md.md).
- **Skill** — a packaged, repeatable workflow Claude can invoke (`/skill-name`).
  See [building-skills](../guides/building-skills.md).
- **Hook** — a command the harness runs automatically at a lifecycle point ("always do X").
  See [hooks-and-automation](../guides/hooks-and-automation.md).
- **Subagent** — a separate Claude instance you delegate work to; returns a conclusion, not its whole
  transcript. See [using-subagents](../guides/using-subagents.md).
- **MCP (Model Context Protocol)** — a standard for connecting the model to external tools/data.
  See [mcp-servers](../guides/mcp-servers.md).
- **RAG (Retrieval-Augmented Generation)** — supplying the model with retrieved documents at query
  time so it answers from real sources instead of memory.
- **Agent** — an LLM that can take actions in a loop (use tools, observe results, decide next step)
  toward a goal, not just produce text.

> TODO: add terms as they come up in the guides.
