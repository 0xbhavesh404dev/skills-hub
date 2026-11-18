---
name: graphify
description: Map a codebase into a queryable knowledge graph with graphify (tree-sitter AST, fully local for code) and query it instead of grepping — trace paths between components, explain concepts, find surprising connections. Use whenever the user mentions graphify, knowledge graphs of a repo, "map this codebase", "what connects X to Y", "how does this codebase fit together", onboarding to an unfamiliar large repo, or asks to visualize code architecture.
---

# Graphify — codebase knowledge graphs

Maps a project (code, docs, PDFs, images, videos) into a knowledge graph you traverse instead of grepping. Code extraction is deterministic tree-sitter AST parsing — no LLM, nothing leaves the machine. Docs/PDFs/images/video get a semantic pass using the configured LLM/key. CLI installed via pipx (`graphify` 0.9.105); source repo cloned at `/Users/bhaveshkumar/Documents/Skills/graphify/`.

## Run

```bash
graphify .                  # build graph for current folder (== /graphify .)
graphify ./docs --update    # re-extract only changed files
graphify . --no-viz         # skip HTML, just report + JSON
graphify . --wiki           # also build a markdown wiki from the graph
graphify . --cluster-only --resolution 1.5   # rerun clustering, more granular
```

Outputs land in `graphify-out/`:

- `graph.html` — interactive force-directed graph (open in browser)
- `GRAPH_REPORT.md` — highlights: key concepts, surprising connections, suggested questions
- `graph.json` — the full graph; query anytime without re-reading files

## Query the graph

```bash
graphify query "what connects auth to the database?"
graphify path "UserService" "DatabasePool"    # shortest path between two nodes
graphify explain "RateLimiter"                # plain-language node + neighbors explainer
```

Workflow: build once, then prefer `path`/`explain`/`query` over re-reading source files when the user asks how components relate.

## Ingest other material

```bash
graphify add https://arxiv.org/abs/1706.03762   # fetch paper, extract, add to graph
graphify add <youtube-url>                      # transcribe video and add
graphify merge-graphs a.json b.json             # cross-repo graph (cross-repo calls/types resolved)
```

## Extras

- `graphify hook install` — auto-rebuild on commit/branch checkout; after `git pull` run `graphify update .`
- `graphify prs` — PR dashboard (CI state, review status, `--triage`, `--conflicts`)
- `graphify export callflow-html` — Mermaid call-flow/architecture HTML
- Ignore files: honors `.gitignore`, `--exclude` patterns, project `.graphifyignore`
- `graphify-mcp` binary also exists if an MCP entry is ever wanted
- Full command reference: https://docs.graphify.com/reference/overview
