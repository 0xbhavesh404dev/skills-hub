---
name: context7
description: Pull up-to-date, version-specific library and framework documentation into context via the Context7 MCP server. Use whenever the user asks about a library's current API, "latest docs for X", correct usage of a framework version, or wants documentation for React, Next.js, Django, any LLM library, etc. — reduces hallucinated APIs from outdated training data.
---

# Context7

Serves current library docs to the model so answers use the real, version-correct API. Source repo: `/Users/bhaveshkumar/Documents/Skills/context7/`.

## Access modes

- **Remote (recommended):** `https://mcp.context7.com/mcp` with header `Authorization: Bearer <CONTEXT7_API_KEY>` — free key from context7.com/dashboard, gives higher rate limits. Ask the user for their key; don't guess.
- **Local:** `npx -y @upstash/context7-mcp` (works without a key at lower rate limits)
- **CLI setup:** `npx ctx7 install` — detects clients, authenticates via OAuth, can install Context7 as skills mode (`npx ctx7 remove` to undo)

## Tools

- `resolve-library-id` — fuzzy match a library name (e.g. "nextjs") to a Context7 ID like `/vercel/next.js`
- `get-library-docs` — fetch docs for that ID; supports topic filtering (e.g. `topic: "routing"`) and a Context7-compatible version from `context7.json` if the user pins one

## Workflow

1. If the user's prompt already includes a Context7 ID (`/org/repo`), skip resolution and call `get-library-docs` directly.
2. Otherwise `resolve-library-id` → pick the closest match → `get-library-docs`.
3. Use the returned docs to answer; cite the library version the docs describe.
