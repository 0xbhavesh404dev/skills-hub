---
name: firecrawl-mcp
description: Scrape, search, crawl, and extract structured data from websites via the Firecrawl MCP server (firecrawl-mcp npm package). Use whenever the user wants to scrape a webpage, crawl a site, map site structure, extract structured JSON from pages, or do web search for LLM/RAG data — mentions of Firecrawl, web scraping, "turn this site into markdown/JSON".
---

# Firecrawl MCP

Web scraping/crawling API turned into MCP tools. Source repo: `/Users/bhaveshkumar/Documents/Skills/firecrawl-mcp-server/` (npm package `firecrawl-mcp`).

## Prerequisite

`FIRECRAWL_API_KEY` (get one at firecrawl.dev, format `fc-...`). Ask the user for it — never guess. Pass via env:

```bash
FIRECRAWL_API_KEY=fc-... npx -y firecrawl-mcp
```

Windows: `cmd /c "set FIRECRAWL_API_KEY=... && npx -y firecrawl-mcp"`. Self-hosted backend: also set `FIRECRAWL_API_URL`.

## MCP config

```json
{
  "mcpServers": {
    "firecrawl": {
      "command": "npx",
      "args": ["-y", "firecrawl-mcp"],
      "env": { "FIRECRAWL_API_KEY": "fc-..." }
    }
  }
}
```

## Tools (all prefixed `firecrawl_`)

- `firecrawl_scrape` — one page → markdown/HTML/screenshot, handles JS rendering
- `firecrawl_search` — web search returning scraped results (RAG-ready)
- `firecrawl_crawl` — crawl a whole site (async; check with `firecrawl_check_crawl_status`)
- `firecrawl_map` — list all URLs of a site without crawling
- `firecrawl_extract` — extract structured JSON from URLs given a schema/prompt
- `firecrawl_agent` / `firecrawl_agent_status` — agentic multi-step scraping jobs
- `firecrawl_interact` — browser automation with page actions before scraping
- Monitor tools (`firecrawl_monitor_create` etc.) — recurring scheduled crawls; usage tools (`firecrawl_credit_usage`) for quota

Full tool schemas live in the cloned repo's `src/`.

## Workflow

1. Single page → `firecrawl_scrape`. Unknown structure → `firecrawl_map` first.
2. Multi-page data → `firecrawl_crawl` or `firecrawl_extract` with a schema.
3. Fresh web data for an answer → `firecrawl_search`.
