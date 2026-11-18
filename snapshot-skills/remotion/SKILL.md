---
name: remotion
description: Scaffold, run, and render programmatic videos in React with the Remotion framework — create a video project, run Remotion Studio, render MP4s, deploy Lambdas. Use when the user wants to make videos with code, "create a Remotion project", render/preview a Remotion composition. For in-depth authoring rules, load the remotion-video-creation skill.
---

# Remotion (framework)

Programmatic video creation in React. Source repo: `/Users/bhaveshkumar/Documents/Skills/remotion/`.

**Companion skill:** `remotion-video-creation` — 29 domain-specific rule files (animations, audio, captions, charts, transitions, 3D…). Read its `rules/<topic>.md` when authoring composition code; this skill covers the surrounding project lifecycle.

## Commands

```bash
npx create-video@latest     # scaffold a new project (choose template)
npm run dev                 # Remotion Studio (live preview in browser)
npx remotion render <Comp> out/video.mp4    # render to MP4
npx remotion render <Comp> out/vid.mp4 --codec=h265 --scale=0.5  # options
npx remotion still <Comp> out/frame.png     # single frame
npx remotion lambda sites deploy            # serverless rendering (needs AWS creds)
npx remotion upgrade                        # keep version-consistent packages
```

## Notes

- Remotion versions are strict — all `@remotion/*` packages must share one version; use `npx remotion upgrade` rather than manually bumping packages.
- Chrome/Chrome Headless Shell is required for rendering; install with `npx remotion browser ensure`.
- Contributing to Remotion itself (the cloned repo): it's a Bun + Turbo monorepo — `bun install`, `bunx turbo run make`, `bunx turbo run lint test` (see its `AGENTS.md`).
