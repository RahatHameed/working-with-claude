# Your first session

A practical walkthrough of going from zero to a productive first Claude Code session.

## Install

> TODO: link official install docs; note CLI / desktop / IDE extension / web options.

## The basic loop

1. **Ask** — describe the task in plain language, with the relevant context.
2. **Watch** — Claude reads files, runs commands, proposes edits.
3. **Review** — read what it did before accepting. Don't rubber-stamp.
4. **Iterate** — correct, refine, or move on.

## A good first task

Pick something low-risk and verifiable:

- "Explain what this file does." (read-only, builds trust)
- "Add a test for function X." (verifiable by running it)
- "Find where Y is configured." (search, no changes)

Avoid making your first task a sweeping refactor on code you can't easily check.

## Useful built-ins

> TODO: fill in the commands you actually use day to day.

- `/clear` — reset context when switching tasks (see [context-management](../prompting/context-management.md)).
- Permission modes — understand what Claude can do without asking.
- `!command` — run a shell command yourself and put its output in the conversation.

## See also

- [Writing good prompts](../prompting/writing-good-prompts.md)
- [When to use AI](03-when-to-use-ai.md)
