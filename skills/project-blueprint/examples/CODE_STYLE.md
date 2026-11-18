# Code Style and Engineering Conventions

> **Status:** Starter template. The video lists `CODE_STYLE.md` but does not show its contents. Conventions below are proposed to fit the Next.js 14 / React / TypeScript / Tailwind stack visible in `ARCHITECTURE.md`.

## 1. General principles

- Prefer readable, explicit code over clever abstractions.
- Keep modules focused and components small enough to understand.
- Use TypeScript types at system boundaries; avoid `any` unless justified and documented.
- Validate untrusted data at runtime.
- Handle loading, empty, error, and success states deliberately.
- Do not commit secrets, generated build output, local caches, or personal environment files.

## 2. Language and framework

- TypeScript for application code.
- React function components and hooks.
- Next.js App Router conventions where applicable.
- Tailwind CSS for styling, using shared design tokens from `DESIGN_SYSTEM.md`.
- Use server components by default; add client components only when browser interactivity or client-only APIs are required.

## 3. Naming conventions

| Item | Convention | Example |
|---|---|---|
| React component files | PascalCase | `ProjectCard.tsx` |
| React components | PascalCase | `ProjectCard` |
| Hooks | `use` + camelCase | `useProject.ts` / `useProject` |
| Functions and variables | camelCase | `createProject` |
| Constants | UPPER_SNAKE_CASE for true constants | `MAX_UPLOAD_SIZE` |
| Types and interfaces | PascalCase | `ProjectSummary` |
| API route folders | framework route convention | `app/api/projects/route.ts` |
| CSS variables | kebab-case | `--color-primary` |

## 4. Component conventions

- Keep components close to the feature that owns them unless reused across features.
- Keep business logic out of presentational components where practical.
- Use explicit props interfaces for non-trivial components.
- Avoid hidden side effects during render.
- Keep accessibility attributes and keyboard behavior part of the component contract.
- Reuse shared components rather than duplicating subtly different controls.

## 5. TypeScript conventions

- Prefer `type` or `interface` consistently; document the team's chosen rule in lint configuration.
- Avoid unsafe type assertions; explain unavoidable cases.
- Use discriminated unions for state machines and result types.
- Represent nullable values explicitly.
- Do not trust API or model output merely because it has a TypeScript type; validate it at runtime.

## 6. Error handling and logging

- Return typed, safe error responses from server boundaries.
- Do not expose stack traces, secrets, SQL, or provider internals to end users.
- Use structured logs with request/job identifiers.
- Log actionable context while redacting tokens, credentials, and sensitive user content.
- Never silently swallow errors.

## 7. Styling

- Use design tokens and shared Tailwind configuration.
- Avoid arbitrary one-off colors, spacing, and radii where a token exists.
- Prefer responsive, mobile-first layouts.
- Support keyboard focus, reduced motion, and accessible contrast.
- Avoid inline styles except for dynamic values that cannot reasonably be expressed with classes.

## 8. Git and pull requests

Suggested commit format: `type(scope): summary`.

Examples: `feat(projects): add project creation`, `fix(auth): enforce project ownership`, `docs(architecture): clarify auth provider`.

Pull requests should include:
- What changed and why.
- Screenshots or recordings for UI changes.
- Tests added or run.
- Migration and configuration notes.
- Security/privacy impact and rollback notes where relevant.

## 9. Tooling to configure

- ESLint for linting.
- Prettier for formatting.
- TypeScript strict mode.
- A pre-commit check for formatting and linting, if the team adopts it.
- CI checks for type-checking, linting, tests, and build.

Exact versions and scripts belong in `package.json` and the repository configuration. Do not assume these tools are already installed.
