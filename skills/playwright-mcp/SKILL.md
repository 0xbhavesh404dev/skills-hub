---
name: playwright-mcp
description: Browser automation and testing via the Microsoft Playwright MCP server — navigate, click, fill forms, screenshot, read console/network, run accessibility snapshots. Use whenever the user wants browser interaction, web app testing/E2E verification, "open this page and check", filling web forms, or mentions Playwright MCP. No API key needed.
---

# Playwright MCP (Microsoft)

Official Playwright MCP server — drives a real browser using **accessibility snapshots** (not pixels), which is fast and reliable. Source repo: `/Users/bhaveshkumar/Documents/Skills/playwright-mcp/` (npm package `@playwright/mcp`).

**Routing:** for everyday coding-agent browser tasks (test a flow, check a page), prefer the `playwright-cli` skill — the CLI is more token-efficient than MCP. Use this MCP mode when the loop benefits from persistent browser state and rich introspection (exploratory automation, self-healing tests, long-running autonomous workflows).

## No API key required

Needs Node.js; downloads browsers on demand (`browser_install` or `npx playwright install`).

## MCP config

```json
{
  "mcpServers": {
    "playwright": {
      "command": "npx",
      "args": ["@playwright/mcp@latest"]
    }
  }
}
```

Useful args: `--browser chrome|firefox|webkit|msedge`, `--headless`, `--caps=vision` (pixel screenshots as alternative to snapshots), `--device` (mobile emulation), `--save-session`, `--storage-state` (reuse login).

## Tools

- `browser_navigate`, `browser_snapshot` (current accessibility tree — the primary "look at the page" tool; element refs it returns feed every interaction tool)
- Interact via snapshot refs: `browser_click`, `browser_type`, `browser_select_option`, `browser_hover`, `browser_drag`, `browser_press_key`, `browser_fill_form`, `browser_wait_for`
- `browser_take_screenshot`, `browser_evaluate` (run JS), `browser_console_messages`, `browser_network_requests`, `browser_file_upload`
- `browser_tabs` (open/switch/close), `browser_resize`, `browser_pdf_save`, `browser_close`
- Vision mode (`--caps=vision`) swaps refs for coordinate-based clicking

## Workflow

1. `browser_navigate` → `browser_snapshot`
2. Interact using the element refs from the latest snapshot; re-snapshot after actions that change the page
3. Verify results via snapshot text, console messages, or screenshots
