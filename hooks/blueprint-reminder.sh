#!/usr/bin/env bash
# blueprint-reminder.sh — ZCode SessionStart/UserPromptSubmit hook.
# If the current working directory is a real project (git repo or has project
# markers) but has none of the 8 blueprint documents, print a short reminder
# so the agent loads the project-blueprint skill before working.
# Silent (exit 0, no output) everywhere else — never noisy.
set -euo pipefail

# cwd: prefer the JSON field hooks send on stdin, fall back to $PWD
CWD=""
if [[ ! -t 0 ]]; then
  CWD="$(timeout 2 python3 -I -c 'import json,sys
try:
    d=json.load(sys.stdin)
    c=d.get("cwd") or d.get("workspace",{}).get("cwd") or ""
    print(c if isinstance(c,str) else "")
except Exception: print("")' 2>/dev/null || true)"
fi
CWD="${CWD:-$PWD}"
[[ -z "$CWD" || ! -d "$CWD" ]] && exit 0
[[ "$CWD" == "$HOME" || "$CWD" == "/tmp" || "$CWD" == "/private/tmp" ]] && exit 0
cd "$CWD" 2>/dev/null || exit 0

# only nag in real projects
is_project=false
[[ -d .git || -f package.json || -f pyproject.toml || -f go.mod || -f Cargo.toml || -f pom.xml || -f build.gradle || -f composer.json || -f pubspec.yaml ]] && is_project=true
[[ "$is_project" != true ]] && exit 0

# skip if any blueprint doc (root or docs/) already exists
for f in PRD.md AGENTS.md ARCHITECTURE.md docs/PRD.md docs/AGENTS.md .blueprint-complete; do
  [[ -f "$f" ]] && exit 0
done

cat <<'MSG'
[project-blueprint] This project has no blueprint documents yet (PRD.md, AGENTS.md, ARCHITECTURE.md, DATABASE.md, SECURITY.md, CODE_STYLE.md, TESTING.md, DESIGN_SYSTEM.md). Before implementing anything, load the `project-blueprint` skill and create all 8 documents customized to this repo (Mode A). After every completed change, update the affected docs (Mode B) and take decisions according to them.
MSG
exit 0
