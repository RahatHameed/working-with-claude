<!--
  Index + per-topic split pattern, for projects whose conventions are too big for one file.
  Keep CLAUDE.md as a SMALL index (critical rules + a map). Put detail in topic files the model
  loads only when relevant — context economy applied to your own docs.
  See ../../guides/writing-claude-md.md and ../../prompting/context-management.md
-->

# Project: <name> — Development Guide (index)

This file is the **index**: critical rules that always apply + a map to per-topic detail. It loads
every session, so it stays short. Topic files are loaded only when relevant to the task.

## Critical rules (always)

- **NEVER** push / tag / open a PR without explicit request.
- **NEVER** commit secrets, `.env`, or `.claude/` local files.
- **NEVER** touch <off-limits dir> (proprietary/generated).
- Verify before claiming done: run tests / the app; report failures honestly.

## Topic map (load what the task needs)

| Topic | File | Load when… |
|---|---|---|
| Architecture | [topics/architecture.md](topics/architecture.md) | designing or moving code across layers |
| Git workflow | [topics/git-workflow.md](topics/git-workflow.md) | branching, committing, releasing |
| Testing | [topics/testing.md](topics/testing.md) | writing or running tests |
| Local env / commands | [topics/environment.md](topics/environment.md) | building, running, debugging locally |

<!--
  How to use this pattern:
  1. Create a `topics/` folder next to this index.
  2. One file per concern; each self-contained so it can be loaded alone.
  3. Keep this index lean — if a rule is critical and short, it lives here; if it's detailed, it goes
     in a topic file and this index just points to it.

  Optional: if you maintain a SHARED guide repo, import its index here so rules aren't duplicated:

      @shared-dev-guide/DEVELOPMENT_GUIDE.md
-->
