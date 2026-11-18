---
name: project-blueprint
description: Create and keep updated the 8 project blueprint documents (PRD, DESIGN_SYSTEM, ARCHITECTURE, DATABASE, SECURITY, CODE_STYLE, TESTING, AGENTS) in every project — the shared instruction manual and technical blueprint for AI coding agents. Use at the start of work in any project (new or existing) before implementing anything, when any of these 8 files is missing or stale, when the user mentions PRD, project docs, blueprint, architecture docs, or multi-agent collaboration, and after every completed task to update the affected docs. Without them agents assume architecture, UI, database, security and style; with them every agent works from the same context.
---

# Project Blueprint — the 8 living project documents

Eight files in the project root act as the instruction manual and technical blueprint. They give every AI agent the knowledge of the entire project before it starts, and are **living documents**: every meaningful change to the project updates them in the same change, so multiple agents (ZCode, Claude Code, Codex, Hermes, …) never work from stale assumptions.

| File | Teaches the agent | Impact of changes to… |
|---|---|---|
| `PRD.md` | WHAT to build — goals, features, users, acceptance criteria | product scope |
| `DESIGN_SYSTEM.md` | HOW it should look — colors, type, spacing, components, breakpoints | any UI |
| `ARCHITECTURE.md` | HOW the system works — stack, structure, APIs, integrations, data flow | services, structure, integrations |
| `DATABASE.md` | HOW data is stored — tables, relationships, constraints, migrations, RLS | schema, data access |
| `SECURITY.md` | WHAT must be protected — authn/authz, secrets, API security, AI-specific risks | auth, credentials, exposure |
| `CODE_STYLE.md` | HOW to write code — naming, conventions, error handling, git | code conventions |
| `TESTING.md` | HOW to verify — test levels, critical journeys, CI gates, definition of done | tests, CI |
| `AGENTS.md` | HOW agents behave — roles, workflow, tools, approval rules | agent workflow |

Templates live in `templates/` of this skill's directory; `examples/` holds a complete worked example (the "AI App Builder" project) showing the expected depth and tone.

## Mode A — Initialize (docs missing or incomplete in a project)

1. Read `templates/PRD.md` through `templates/AGENTS.md` (8 files) and skim `examples/PRD.md` + `examples/ARCHITECTURE.md` for the expected depth.
2. Analyze the actual project: existing code, stack, structure, UI patterns, schema, tests. Evidence over invention — every statement must come from the repo or the user.
3. Generate all 8 files into the project root, customized to this project. Where a fact is unknown, write an explicit `> TODO(user):` line instead of guessing — never fabricate stack names, metrics, or requirements.
4. Ask the user only the questions that block real decisions (from the docs' open-questions sections); batch them into one message.
5. Summarize what was created and confirm the 8 files exist.

## Mode B — Maintain (the rule that makes this work)

**After every completed task — before reporting done — update the affected documents.** Use the impact map above: if the change touched a domain, edit that file in the same change. Concretely:

1. Before finishing, list what the change altered: features, UI, structure/integrations, schema, security surface, conventions, tests, agent workflow.
2. Update each affected file's relevant section only — surgical edits, never rewrite the whole doc. Update acceptance criteria in PRD when scope changes; add migrations to DATABASE when schema changes; add the test to TESTING when you write one; record decisions in ARCHITECTURE's decisions section when you choose between options.
3. Keep docs truthful and lean: remove statements the change made false. A stale doc is worse than a missing one.
4. Mention in your final summary which docs you updated (e.g. "docs updated: ARCHITECTURE.md, DATABASE.md").
5. If nothing was affected, say nothing — no ritual updates.

**Reading order when starting work in a repo that has these docs:** `AGENTS.md` → `PRD.md` → `ARCHITECTURE.md` → `DATABASE.md` (if the task touches data) → then the docs for the task's surface (`DESIGN_SYSTEM`, `SECURITY`, `CODE_STYLE`, `TESTING`).

## Multi-agent rule

These 8 files are the shared source of truth across every agent working in the repo. Never rely on a previous conversation's assumptions — read the docs. When different agents (implementer, reviewer, tester) work the same repo, they coordinate through these files: implementers record what changed, reviewers check docs vs code, testers read acceptance criteria from PRD and journeys from TESTING.

## Quality bar

- Specific beats generic: "Next.js 15 App Router, Tailwind v4, Postgres via Supabase" — not "a modern framework".
- Every doc has a one-line purpose header and status; decisions get dates.
- `> TODO(user):` marks every unknown; TODOs are answered by the user, then removed.
- The 8 files live in the project root (or `docs/` if the project already keeps docs there) and are committed with the code they describe.
