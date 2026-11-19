#!/usr/bin/env bash
# =============================================================================
# skills-hub installer — one command, two install options.
#
#   Option 1 (bundle):   install the exact skill snapshot shipped in ./skills
#                        — offline, no GitHub cloning, fastest.
#   Option 2 (sources):  clone the upstream GitHub repos from sources.tsv and
#                        copy skills from them — use when you want git-pull
#                        updates (run again with --update after pulling).
#
# Usage:
#   bash setup-skills.sh                        # Option 1, ZCode (~/.zcode/skills)
#   bash setup-skills.sh --mode sources         # Option 2
#   bash setup-skills.sh --mode both            # bundle + clone sources for updates
#   bash setup-skills.sh --dest ~/.claude/skills        # any agent's skills dir
#   bash setup-skills.sh --sync claude,codex,cursor,agents  # symlink one copy into every agent
#   bash setup-skills.sh --update               # after `git pull` of hub and/or sources:
#                                               # refresh changed skills, re-apply overrides
#   bash setup-skills.sh --skip-clis            # skip graphify / playwright-cli installs
#
# Idempotent: existing skills/repos are kept unless --update is given.
# =============================================================================
set -euo pipefail

HUB="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="${HOME}/.zcode/skills"
MODE="bundle"            # bundle | sources | both
UPDATE=false
SYNC_TARGETS=""
SKIP_CLIS=false

while [[ $# -gt 0 ]]; do
  case "$1" in
    --mode) MODE="$2"; shift 2 ;;
    --dest) DEST="$2"; shift 2 ;;
    --sync) SYNC_TARGETS="$2"; shift 2 ;;
    --update) UPDATE=true; shift ;;
    --skip-clis) SKIP_CLIS=true; shift ;;
    *) echo "unknown arg: $1"; exit 1 ;;
  esac
done
[[ "$MODE" == both ]] && { MODE="bundle"; WANT_SOURCES=true; } || WANT_SOURCES=false

mkdir -p "$DEST"
log() { printf '\n\033[1;36m==> %s\033[0m\n' "$*"; }

CLONE_ROOT="${HUB}/sources"    # Option 2 clones live here (kept out of the bundle)

copy_glob() {  # copy_glob <glob-root> <glob> <dest> <update>
  local root="$1" glob="$2" dest="$3" upd="$4" n=0
  for d in "$root"/$glob; do
    [[ -d "$d" && -f "$d/SKILL.md" ]] || continue
    local name; name="$(basename "$d")"
    [[ "$name" == "expo-skill-eval" ]] && continue        # expo internal eval harness
    if [[ -d "$dest/$name" && "$upd" != true ]]; then continue; fi
    [[ "$upd" == true ]] && rm -rf "$dest/$name"
    cp -R "$d" "$dest/$name" && n=$((n+1))
  done
  echo "$n"
}

if [[ "$MODE" == bundle ]]; then
  log "Option 1 — installing bundled snapshot (exact, offline)"
  n=0
  for d in "$HUB"/skills/*/; do
    name="$(basename "$d")"
    [[ -d "$DEST/$name" && "$UPDATE" != true ]] && continue
    [[ "$UPDATE" == true ]] && rm -rf "$DEST/$name"
    cp -R "$d" "$DEST/$name" && n=$((n+1))
  done
  echo "  ${n} skills copied into $DEST"
fi

if [[ "$MODE" == sources || "$WANT_SOURCES" == true ]]; then
  log "Option 2 — cloning upstream repos from sources.tsv"
  while IFS='|' read -r m repo as glob; do
    [[ "$m" =~ ^#.*$ || -z "$m" ]] && continue
    dir="${CLONE_ROOT}/${as}"
    if [[ -d "$dir/.git" ]]; then
      if [[ "$UPDATE" == true ]]; then git -C "$dir" pull --ff-only -q && echo "  updated: $repo"; else echo "  ok (cached): $repo"; fi
    else
      git clone --depth 1 "https://github.com/${repo}.git" "$dir" 2>&1 | tail -1
    fi
    if [[ "$m" == skills && "$MODE" == sources ]]; then
      n=$(copy_glob "$CLONE_ROOT" "$glob" "$DEST" "$UPDATE")
      echo "    -> ${n} skills from $repo"
    fi
  done < "$HUB/sources.tsv"
  if [[ "$MODE" == sources ]]; then
    n=0
    for d in "$HUB"/snapshot-skills/*/; do
      name="$(basename "$d")"
      rm -rf "$DEST/$name"                                # hand-made fixes always win
      cp -R "$d" "$DEST/$name" && n=$((n+1))
    done
    echo "  overrides re-applied: ${n} (snapshot-skills)"
  fi
fi

if [[ "$SKIP_CLIS" != true ]]; then
  log "Global CLIs (best-effort)"
  if ! command -v graphify >/dev/null 2>&1; then
    if command -v pipx >/dev/null 2>&1; then pipx install graphifyy
    elif command -v uv >/dev/null 2>&1; then uv tool install graphifyy
    elif command -v brew >/dev/null 2>&1; then brew install pipx && pipx install graphifyy
    else echo "  !! install pipx or uv, then: pipx install graphifyy"; fi
  else echo "  ok: graphify"; fi
  if ! command -v playwright-cli >/dev/null 2>&1; then
    npm install -g @playwright/cli@latest || echo "  !! npm not found — install Node.js first"
  else echo "  ok: playwright-cli"; fi
fi

# Hook: remind agents in projects lacking blueprint docs (idempotent)
if [[ -d "$HOME/.zcode" ]]; then
  mkdir -p "$HOME/.zcode/hooks"
  cp "$HUB/hooks/blueprint-reminder.sh" "$HOME/.zcode/hooks/" && chmod +x "$HOME/.zcode/hooks/blueprint-reminder.sh"
  python3 - "$HOME/.zcode/cli/config.json" <<'PY' || echo "  !! hook registration skipped — add blueprint-reminder.sh manually"
import json, os, sys
p = sys.argv[1]
if not os.path.exists(p): sys.exit(0)
cfg = json.load(open(p))
entry = {"hooks": [{"args": [], "command": os.path.expanduser("~/.zcode/hooks/blueprint-reminder.sh"), "timeoutMs": 3000, "type": "process"}]}
events = cfg.setdefault("hooks", {}).setdefault("events", {})
changed = False
for ev in ("SessionStart", "UserPromptSubmit"):
    lst = events.setdefault(ev, [])
    if not any("blueprint-reminder" in h.get("command", "") for g in lst for h in g.get("hooks", [])):
        lst.append(entry); changed = True
if changed: json.dump(cfg, open(p, "w"), indent=2)
PY
  echo "  blueprint reminder hook installed"
fi

if [[ -n "$SYNC_TARGETS" ]]; then
  log "Syncing into other coding agents"
  IFS=',' read -ra T <<< "$SYNC_TARGETS"
  declare -A DIRS=( [claude]="$HOME/.claude/skills" [codex]="$HOME/.codex/skills" [cursor]="$HOME/.cursor/skills" [agents]="$HOME/.agents/skills" )
  for t in "${T[@]}"; do
    target="${DIRS[$t]:-}"
    [[ -z "$target" ]] && { echo "  !! unknown target '$t' (claude|codex|cursor|agents)"; continue; }
    mkdir -p "$target"
    for d in "$DEST"/*/; do
      name="$(basename "$d")"
      [[ -e "$target/$name" ]] || ln -s "$DEST/$name" "$target/$name"
    done
    echo "  $t -> $target"
  done
fi

log "Done — $(ls -d "$DEST"/*/ 2>/dev/null | wc -l | tr -d ' ') skills in $DEST"
cat <<'KEYS'

API keys the skills will ask you for at runtime (set as env or paste when prompted):
  TYPESAFE_API_KEY    save-token-jev (context compaction CLI)
  FIGMA_API_KEY       figma-context-mcp (Figma personal access token)
  FIRECRAWL_API_KEY   firecrawl-mcp (fc-... from firecrawl.dev)
  CONTEXT7_API_KEY    context7 docs lookups (optional, free at context7.com/dashboard)

Updating skills later:
  - Bundle mode:  git pull this hub repo, then re-run with --update
  - Sources mode: re-run with --update (git-pulls every cloned upstream, refreshes skills,
                  re-applies snapshot-skills overrides on top)

ZCode extras (not covered here): install marketplace plugins (e.g. design) via the Plugins UI.
KEYS
