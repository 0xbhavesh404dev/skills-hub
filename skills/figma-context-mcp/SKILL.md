---
name: figma-context-mcp
description: Fetch simplified design data from Figma via the Framelink figma-developer-mcp server (CLI fetch or MCP mode). Use whenever the user shares a figma.com link, asks to implement/build a Figma design, extract design specs, layout, styles, or download Figma images/assets — even if they just paste a Figma URL without explanation.
---

# Figma Context MCP (Framelink)

Fetches design data from the Figma REST API and simplifies it into compact layout/style context for coding agents. Two ways to use it:

1. **Direct CLI fetch** (one-shot, no setup) — best for implementing a design from a Figma link.
2. **MCP server mode** — registers tools `get_figma_data` and `download_figma_images` in any MCP client (Cursor, Claude, ZCode, etc.). Needed only for repeated use or image downloads through MCP.

Source repo: `/Users/bhaveshkumar/Documents/Skills/figma-context-mcp/` (npm package: `figma-developer-mcp`).

## Prerequisite: Figma API key

All Figma API access needs a Personal Access Token. Ask the user for it — never guess. It can come from:

- env: `FIGMA_API_KEY=...`
- flag: `--figma-api-key=...` (or `--figma-oauth-token=...` for OAuth)

Users create tokens at Figma → Settings → Personal access tokens. Keys are secrets: pass via env, don't echo them into files.

## Direct fetch (recommended for one-off design work)

```bash
FIGMA_API_KEY=<key> npx -y figma-developer-mcp@latest fetch "https://www.figma.com/design/FILE_KEY/Name?node-id=123-456" --format=tree
```

Flags:

- `--format tree|yaml|json` — tree is compact (default yaml); json for exact serialization
- `--depth <n>` — limit tree traversal depth (only when the user asks to limit)
- `--file-key <key>` / `--node-id 1234:5678` — override URL-derived values
- `--env <path>` — load key from a .env file instead

It prints simplified design data (node tree, layout, fills, text, styles) to stdout. Implement the design directly from that output.

## MCP server mode

For clients with an `mcpServers` config:

```json
{
  "mcpServers": {
    "Framelink Figma MCP": {
      "command": "npx",
      "args": ["-y", "figma-developer-mcp", "--figma-api-key=YOUR-KEY", "--stdio"]
    }
  }
}
```

macOS/Linux as shown; Windows wraps in `cmd /c`. Other flags: `--port/--host` (HTTP mode instead of `--stdio`), `--skip-image-downloads`, `--imageDir <dir>` (sandbox for image writes; defaults to server cwd), `--no-telemetry`.

### Tools

**`get_figma_data`** — fetch simplified design data.
- `fileKey` (required): alphanumeric key from the URL, e.g. `figma.com/design/<fileKey>/...`
- `nodeId` (optional but always use when the URL has one): `1234:5678`. Instance-override nodes look like `I5666:180910;1:10515;1:10336` — semicolons are part of one node ID, not multiple nodes.
- `depth`: don't set unless the user asks.

**`download_figma_images`** — render/export nodes as PNG/SVG/GIF files.
- `fileKey`, `nodes[]` each `{ nodeId, fileName }` plus `imageRef` (IMAGE fill) / `gifRef` (animated GIF) when the Figma data shows one; omit both for vector SVG export
- `pngScale` (default 2)
- `localPath`: relative to the server's image directory (e.g. `public/images`); absolute paths only allowed inside it

## Parsing Figma URLs

- File key: `figma.com/(file|design)/<fileKey>/...`
- Node: URL query `node-id=123-456` → API form `1234:5678` (dash in URLs, colon in API; both accepted)

## Workflow

1. Get the Figma URL (and API key if not already known).
2. Fetch the design data (CLI fetch or `get_figma_data`).
3. Implement the design from the returned context.
4. If the design references images/vector fills the user wants as real assets, download them (`download_figma_images`), writing into the project's asset directory (e.g. `public/images`).
