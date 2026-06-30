# Working with Claude

A practical, opinionated handbook for getting **real development work done** with Claude (and
similar LLMs). Built from hands-on experience — every technique here is something I actually use, not
theory copied from docs.

Most well-known repos in this space are either **generic prompting courses** (model-agnostic theory)
or **"awesome" link-lists** (directories of tools). This one sits in between: a **daily-workflow
handbook** for developers using Claude Code and LLM assistants — how to set them up, prompt them,
verify their output, and not get burned.

> **Status:** living document. Sections fill in over time. Examples-first — concrete artifacts beat
> abstract advice.

## Who this is for

- Developers new to Claude Code / LLM-assisted development who want a fast, honest on-ramp.
- Experienced users who want sharper habits (context economy, verification, reusable skills).
- Anyone using *any* capable LLM — the prompting, verification, and workflow chapters are written
  model-agnostically; the tooling chapters are Claude Code-specific and say so.

## How to navigate

Read top-to-bottom if you're new; otherwise jump to what you need.

| Section | What's in it |
|---|---|
| [getting-started/](getting-started/) | Mental model, your first session, when AI helps vs. hurts |
| [prompting/](prompting/) | Writing good prompts, managing context, common mistakes |
| [guides/](guides/) | How to create & use the building blocks: `CLAUDE.md`, skills, subagents, MCP, hooks, code review |
| [workflows/](workflows/) | End-to-end recipes: features, debugging, refactoring, tests |
| [examples/](examples/) | Real, copy-pasteable artifacts (CLAUDE.md files, skills, hooks, prompt templates) |
| [best-practices/](best-practices/) | Verification, security/secrets, git discipline |
| [reference/](reference/) | Glossary and curated links |

## The core principles (the whole repo in five lines)

1. **Verify, don't trust.** A confidently-wrong answer is the default failure mode. Run it, read the
   source, check the claim — see [best-practices/verification.md](best-practices/verification.md).
2. **Context economy.** Give the model what's relevant and nothing more. Big context ≠ good context.
3. **Leave breadcrumbs.** Persist work state between sessions so the next one resumes cleanly.
4. **Codify what works.** Turn repeated workflows into `CLAUDE.md` rules and reusable skills.
5. **Stay in the loop.** AI assists; a human decides, reviews, and ships.

## Contributing / using this yourself

This is a personal handbook — fork it, copy what's useful, and adapt it to your stack. If you build
something reusable (a skill, a hook, a CLAUDE.md), drop it in `examples/` with a short note on how to
use it.

## License

MIT — see [LICENSE](LICENSE).
