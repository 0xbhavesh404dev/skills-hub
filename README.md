# skills-hub

Bhavesh's complete coding-agent skills collection — **628 skills** from 18 GitHub repos, installable on any machine and in any coding agent (ZCode, Claude Code, Codex, Cursor, or anything that reads a skills directory).

**Give this repo to your coding agent and say: "clone this repo, read README.md, and install the skills."** Everything the agent needs is in this file.

---

## What's inside

| Path | What it is |
|---|---|
| `skills/` | **Option 1** — the exact installed snapshot: all 628 skill folders, ready to copy |
| `sources.tsv` | **Option 2** — the machine manifest: every upstream GitHub repo behind the skills, with its skill path |
| `snapshot-skills/` | 15 skills not derivable from any repo (hand-written wrappers, fixes) — applied last, always win |
| `setup-skills.sh` | The installer — handles both options |

---

## Option 1 — Install from the bundle (recommended, offline, exact)

Installs the exact skill code shipped in this repo. No upstream cloning needed.

```bash
git clone https://github.com/0xbhavesh404dev/skills-hub.git
bash skills-hub/setup-skills.sh                    # ZCode: ~/.zcode/skills
bash skills-hub/setup-skills.sh --dest ~/.claude/skills   # Claude Code
bash skills-hub/setup-skills.sh --dest ~/.codex/skills    # Codex
bash skills-hub/setup-skills.sh --dest ~/.cursor/skills   # Cursor
```

To install into every agent at once (one canonical copy, symlinked everywhere):

```bash
bash skills-hub/setup-skills.sh --sync claude,codex,cursor,agents
```

**Update later:** `git pull` this repo, then re-run the same command with `--update` (refreshes changed skills).

---

## Option 2 — Install from upstream GitHub sources (updatable)

Clones each source repo listed in `sources.tsv` and copies the skills from them. Use this when you want to track the upstream repos.

```bash
bash skills-hub/setup-skills.sh --mode sources
```

The manifest (`sources.tsv`) records **every GitHub URL** behind the skills, in install order:

| Source repo | Skills | Notes |
|---|---|---|
| https://github.com/affaan-m/ECC | 327 | base set, installs first |
| https://github.com/vercel-labs/agent-desktop | 6 | incl. jev-desktop |
| https://github.com/anthropics/skills | 19 | claude-api is overridden by snapshot (upstream description >1024 chars bug) |
| https://github.com/obra/superpowers | 15 | |
| https://github.com/wshobson/agents | 183 | 91 plugins; only skills installed (agents/commands not) |
| https://github.com/expo/skills | 24 | expo-overview routes the rest |
| https://github.com/mattpocock/skills | 39 | |
| https://github.com/microsoft/playwright-cli | 1 | |
| https://github.com/mizorewww/laya-mlx | wrapper: `laya-decisions` | docs clone only |
| https://github.com/IAmUnbounded/save-token-jev-clean | wrapper: `save-token-jev` | needs TYPESAFE_API_KEY |
| https://github.com/glips/figma-context-mcp | wrapper: `figma-context-mcp` | needs FIGMA_API_KEY |
| https://github.com/firecrawl/firecrawl-mcp-server | wrapper: `firecrawl-mcp` | needs FIRECRAWL_API_KEY |
| https://github.com/ahujasid/mcp-for-blender | wrapper: `blender-mcp` | needs Blender + addon |
| https://github.com/microsoft/playwright-mcp | wrapper: `playwright-mcp` | no key |
| https://github.com/upstash/context7 | wrapper: `context7` | optional CONTEXT7_API_KEY |
| https://github.com/remotion-dev/remotion | wrapper: `remotion` | authoring rules live in ECC's remotion-video-creation |
| https://github.com/expo/expo | — | SDK docs source, no skills |
| https://github.com/Graphify-Labs/graphify | wrapper: `graphify` | CLI via pipx |

**Update later:** re-run with `--update` — it `git pull`s every cloned source, refreshes changed skills, and re-applies `snapshot-skills/` overrides on top.

Use `--mode both` to install the bundle now **and** clone the sources for future updates.

---

## The installer also does

- Installs global CLIs: `graphify` (pipx) and `playwright-cli` (npm) — skip with `--skip-clis`
- Prints the API-key checklist (keys are secrets, never stored in this repo):

  | Key | Used by |
  |---|---|
  | `TYPESAFE_API_KEY` | save-token-jev |
  | `FIGMA_API_KEY` | figma-context-mcp |
  | `FIRECRAWL_API_KEY` | firecrawl-mcp (fc-… from firecrawl.dev) |
  | `CONTEXT7_API_KEY` | context7 (optional, free) |

## Not covered by this repo

- **ZCode marketplace plugins** (e.g. `design@zcode-plugins-official`) — install via the Plugins UI; they live in the plugin cache, not the skills dir.
- **Homebrew tools** (`gh`, `node`, `pipx`) — the installer needs git + bash; install the rest as prompted.

## Repo hygiene

- Private repo — only you can access it.
- No secrets are committed: skill files reference API keys by name only.
- After adding/changing skills locally, refresh the bundle: `rsync -a --delete ~/.zcode/skills/ skills/ && rm -f skills/.DS_Store`, then commit and push.
