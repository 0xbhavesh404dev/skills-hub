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

## Blueprint reminder hook (ZCode)

`hooks/blueprint-reminder.sh` is installed by `setup-skills.sh` (when `~/.zcode` exists) and registered as a `SessionStart` + `UserPromptSubmit` hook: whenever the agent is in a real project (git repo / package.json / etc.) that has none of the 8 blueprint documents, the agent gets a one-line reminder to load the `project-blueprint` skill and create them first. Silent everywhere else. To change the behavior, edit `~/.zcode/hooks/blueprint-reminder.sh` — remove the two hook entries from `~/.zcode/cli/config.json` to disable.

## Adding or changing skills later — refresh & push

**One command** (does everything: mirrors the live install into `skills/`, refreshes `snapshot-skills/`, commits, pushes):

```bash
bash refresh.sh                     # auto commit message
bash refresh.sh "added expo-x"      # custom commit message
```

Or manually:

```bash
# 1. mirror the live skills dir into the bundle
rsync -a --delete ~/.zcode/skills/ ~/Documents/Skills/skills-hub/skills/ --exclude .DS_Store

# 2. if you edited one of the 15 snapshot skills (wrappers/fixes), copy it there too
cp -R ~/.zcode/skills/<skill-name> ~/Documents/Skills/skills-hub/snapshot-skills/

# 3. if you installed skills from a NEW GitHub repo, add it to sources.tsv
#    (format: mode|owner/repo|local-dirname|skill-glob — see the file's header)

# 4. commit + push
cd ~/Documents/Skills/skills-hub && git add -A && git commit -m "refresh skills" && git push
```

**Then, on any machine/agent that cloned this repo:** `git pull`, then re-run the installer with `--update` (bundle mode refreshes changed skills; sources mode also `git pull`s the upstream repos and re-applies your `snapshot-skills/` fixes on top).

## Repo hygiene

- Private repo — only you can access it.
- No secrets are committed: skill files reference API keys by name only.
- `refresh.sh` mirrors `~/.zcode/skills` exactly — pruning a skill locally removes it from the hub on the next refresh.
