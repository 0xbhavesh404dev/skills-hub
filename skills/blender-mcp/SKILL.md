---
name: blender-mcp
description: Control Blender 3D from the agent via the mcp-for-blender MCP server — scene inspection, executing Blender Python code, screenshots, PolyHaven/Hyper3D assets. Use whenever the user mentions Blender, 3D modeling/scene tasks driven by AI, "build this in Blender", or blender-mcp.
---

# Blender MCP (mcp-for-blender)

Lets an agent drive a running Blender instance. Source repo: `/Users/bhaveshkumar/Documents/Skills/mcp-for-blender/` (PyPI: `mcp-for-blender`, formerly `blender-mcp` — legacy `uvx blender-mcp` still works).

## Requirements

- Blender installed (addon ships with the repo: `addon.py`, installable via `install.sh` / `install.ps1`)
- `uv`/`uvx` available (the setup command installs it if missing)

## Setup (one command)

```bash
uvx mcp-for-blender setup
```

Detects MCP clients, adds the `blender` server entry, and installs the Blender addon (keeping `.bak` backups). Then:

1. Fully quit and reopen the AI app
2. Open Blender → sidebar (N key) → **BlenderMCP** tab → **Connect to MCP Server** (default port 9876)
3. The addon starts its socket server when Blender runs

Manual MCP config instead of setup:

```json
{
  "mcpServers": {
    "blender": {
      "command": "uvx",
      "args": ["mcp-for-blender"]
    }
  }
}
```

## Tools

- `get_scene_info` — objects, materials, stats of current scene
- `get_addon_status` — whether the Blender addon is connected
- `execute_blender_code` — run arbitrary `bpy` Python inside Blender (primary tool; build/modify anything with it)
- Viewport screenshot, object info, PolyHaven asset download, Hyper3D/other integrations — full list in the clone's `src/blender_mcp/server.py`

## Workflow

1. Check `get_addon_status` — if not connected, the Blender app isn't running or the addon server isn't connected; ask the user to connect in Blender first.
2. Inspect with `get_scene_info` before changing anything.
3. Make changes via `execute_blender_code` (small, verifiable steps — script errors surface directly in Blender).
