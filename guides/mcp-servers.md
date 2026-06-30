# MCP servers

The **Model Context Protocol (MCP)** lets Claude connect to external tools and data — issue trackers,
databases, browsers, internal APIs — through a standard interface. It's how you give the model
*capabilities* beyond reading and editing your files.

## What you get

- Read/act on systems outside the repo (e.g. fetch a ticket, query a service, drive a browser).
- Keep credentials in the MCP server config rather than pasting data into prompts.

## When to add one

- You repeatedly copy-paste data from an external system into the chat.
- A workflow needs live state the model can't get from files.

## Cautions

> TODO: expand with concrete setup steps for the servers you use.

- **Trust boundary** — an MCP server can do real things in real systems. Understand its permissions.
- **Auth** — interactively-authenticated servers may not be available in headless/automated runs.
- **Secrets** — configure credentials in the server, never inline in prompts or `CLAUDE.md`. See
  [security-and-secrets](../best-practices/security-and-secrets.md).

## See also

- [Hooks and automation](hooks-and-automation.md)
- [Security and secrets](../best-practices/security-and-secrets.md)
