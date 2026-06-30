<!--
  Per-language example: a TypeScript / Node project CLAUDE.md.
  Copy to <repo>/CLAUDE.md and replace the angle-bracket bits.
-->

# Project: <name>

<One line: what this app/package does.>

- **Runtime:** Node <e.g. 22> (see `.nvmrc` / `package.json` engines)
- **Package manager:** <npm / pnpm / yarn> — use the one matching the lockfile, don't switch.
- **Framework:** <e.g. Next.js / Express / none>

## Critical rules

- **NEVER** push or open a PR without me asking.
- **NEVER** commit secrets or `.env*`. Use env vars; never hardcode keys.
- **Don't switch package managers** or regenerate the lockfile unless asked.
- No `any` to silence the type-checker — fix the type.

## Commands

```bash
# Setup
<pnpm install | npm ci>

# Test (run before claiming anything works)
<pnpm test | npm test>

# Quality
<pnpm lint>            # eslint
<pnpm typecheck>       # tsc --noEmit
<pnpm format>          # prettier

# Run
<pnpm dev>
```

## Conventions

- **Style:** ESLint + Prettier; let the tools format — match existing config.
- **Types:** strict TypeScript; prefer explicit types on exported APIs.
- **Tests:** <vitest / jest>, colocated as `*.test.ts` (or under `__tests__/`).
- **Imports:** use the configured path aliases (`@/...`) over deep relative paths.
- **Commits:** `TICKET-ID Short description`; branch off `main`.

## Architecture notes

- <e.g. "Server code in `app/` (RSC by default); mark client components with `'use client'`.">
- <e.g. "Shared types in `types/`; don't duplicate them per feature.">

## Gotchas

- <e.g. "Env vars must be added to `env.ts` schema or the build fails.">
