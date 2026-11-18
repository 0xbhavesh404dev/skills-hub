---
name: save-token-jev
description: Compact long agent/coding-session transcripts with save-token-jev, which keeps user and assistant text verbatim and prunes only stale tool calls/results, guided by the Jev API. Use when a transcript or rollout JSONL is too long, built-in compaction loses tool results, or when wiring compaction hooks into Codex CLI, Claude Code, or OpenCode.
---

# save-token-jev

Jev-guided context compaction for coding agents. Instead of an LLM rewriting old context
into a lossy summary, the Jev API decides which tool calls/results still matter; user and
assistant text is always kept verbatim. A tool call is kept with its full result, kept with
a bounded result, or removed together with its result. Fail-open: any error falls back to
the host's built-in compaction.

- Repo (built): `/Users/bhaveshkumar/Documents/Skills/save-token-jev-clean`
- Requires Node 20+ (present) and a `TYPESAFE_API_KEY` exported in the environment.

## CLI (compact a transcript)

Run via Node from the repo (the package is built there, not installed globally):

```bash
node /Users/bhaveshkumar/Documents/Skills/save-token-jev-clean/dist/cli.js compact \
  --format anthropic --input transcript.json --output compacted.json
```

Formats: `anthropic`, `openai-responses`, `openai-chat`, `opencode`, `codex-jsonl`
(Codex rollout JSONL), and the normalized `{ role, parts }` format. Output JSON goes to
stdout (pipeable); diagnostics go to stderr.

```bash
node .../dist/cli.js doctor    # check env readiness (key, model)
```

## Library

`npm install` it from the repo path or import from `dist/` — zero runtime dependencies.
Transcript adapters decode host formats into the normalized model; custom adapters
implement one small interface (see repo README, "Supported hosts").

## Hook integrations (only when the user asks to wire one up)

- **Codex CLI**: copy `hooks/hooks.json` into `.codex/hooks.json` (project) or `~/.codex/hooks.json` (user-level), replacing `${PLUGIN_ROOT}` with the repo's absolute path. Flow: `PreCompact` scores and stores retained context, then `SessionStart(source=compact)` reinjects it.
- **OpenCode V2**: install as an npm plugin and list `"plugins": ["save-token-jev"]`; it replaces the compaction summary via `session.hook("compaction")`.
- **Claude Code**: needs `CLAUDE_CODE_ENABLE_FUNCTION_HOOKS=1` plus `--plugin-dir ./plugins/claude-save-token-jev`; function hooks run sandboxed, so the key must reach Claude itself (`TYPESAFE_API_KEY` in the launch environment).

Do not edit the repo's built `dist/`; rebuild with `npm run build` inside the repo if source changes.
