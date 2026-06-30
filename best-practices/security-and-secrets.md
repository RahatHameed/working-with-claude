# Security and secrets

LLM-assisted development adds a few specific risks. None are exotic; all are avoidable with habits.

## Never paste secrets into prompts

- API keys, tokens, passwords, private customer data — don't put them in the conversation. Treat the
  prompt like a place that could be logged.
- Use config/credential mechanisms (env vars, MCP server config, secret managers) instead of inlining.

## Keep secret config out of git

- Machine-specific or secret settings → `settings.local.json` (gitignored), not the committed
  `settings.json` or `CLAUDE.md`.
- Don't commit local `.claude/` state that contains paths, tokens, or work notes you don't intend to
  share.

## Don't overclaim in security-adjacent output

- For docs/blogs/comments touching security or data, **match the code exactly and understate**. Saying
  a feature touches less data than it does is dangerous; rounding up is worse. See
  [verification](verification.md).
- Put the safety caveat **before** the example, not as a footnote.

## Trust boundaries with tools/MCP

- An MCP server or a hook can perform real actions in real systems. Understand what each can do before
  enabling it. See [mcp-servers](../guides/mcp-servers.md) and
  [hooks-and-automation](../guides/hooks-and-automation.md).

## Keep a human gate on irreversible actions

- Deletes, force-pushes, production changes, anything outward-facing — confirm before doing, even when
  the model is confident. See [git-discipline](git-discipline.md).

## See also

- [Verification](verification.md)
- [Git discipline](git-discipline.md)
