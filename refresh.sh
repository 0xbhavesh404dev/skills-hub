#!/usr/bin/env bash
# refresh.sh — refresh the skills bundle from the live install and push to GitHub.
#
#   bash refresh.sh                # bundle refresh + auto commit/push (if changes)
#   bash refresh.sh "added expo-x" # same, with a custom commit message
#
# What it does:
#   1. rsync the live skills dir (~/.zcode/skills) into ./skills  (exact mirror)
#   2. mirror live edits of the 15 snapshot skills into ./snapshot-skills
#   3. commit + push (skips silently if nothing changed)
set -euo pipefail

HUB="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LIVE="${HOME}/.zcode/skills"
MSG="${1:-refresh skills from live install}"

cd "$HUB"

log() { printf '\033[1;36m==> %s\033[0m\n' "$*"; }

log "mirroring live skills into skills/"
rsync -a --delete "$LIVE/" skills/ --exclude '.DS_Store'
# never mirror the 5 pre-existing + wrapper snapshots away — they live in both
# places and skills/ must keep them (rsync --delete only removes dirs absent
# from the live dir; the snapshot skills exist there too, so they survive).

log "refreshing snapshot-skills/ from live install"
for s in laya-decisions save-token-jev figma-context-mcp firecrawl-mcp blender-mcp \
         playwright-mcp context7 remotion graphify imagegen openai-docs \
         reverse-engineer-anything review-agent skill-installer claude-api \
         project-blueprint; do
  [[ -d "$LIVE/$s" ]] && rm -rf "snapshot-skills/$s" && cp -R "$LIVE/$s" "snapshot-skills/$s"
done

if [[ -n "$(git status --porcelain)" ]]; then
  git add -A
  git commit -q -m "$MSG"
  git push -q
  log "pushed: $MSG"
  log "now in any agent that cloned this repo: git pull, then re-run setup-skills.sh --update"
else
  log "no changes — nothing to push"
fi
