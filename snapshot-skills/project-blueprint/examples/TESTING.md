# Testing Strategy

> **Status:** Starter template. The video lists `TESTING.md` but does not show its contents. The visible `AGENTS.md` preview names Jest and Playwright as testing tools; this document proposes how to use them and should be adapted to the actual repository.

## 1. Goals

- Verify core user journeys from idea creation through preview and deployment.
- Prevent regressions in authentication, authorization, project isolation, and billing.
- Validate generated output before it can be previewed or deployed.
- Make failures reproducible through deterministic fixtures and useful diagnostics.

## 2. Test levels

| Level | What to test | Suggested tooling |
|---|---|---|
| Unit | Pure functions, validators, reducers, formatting, business rules | Jest (as named in the agent preview) |
| Component | UI states, interactions, accessibility basics | React Testing Library + Jest (proposed) |
| Integration | API handlers, database access, auth, provider adapters, job lifecycle | Jest with isolated test services (proposed) |
| End-to-end | Sign-in, project creation, generation, preview, integrations, deployment flow | Playwright (as named in the agent preview) |
| Security | Tenant isolation, permission boundaries, sandbox restrictions, secret redaction | Automated tests + manual review |

## 3. Critical user journeys

1. A new user signs in and creates a project.
2. A user submits a natural-language app description.
3. The generation job moves through queued, running, completed, or failed states.
4. A user previews generated output in an isolated environment.
5. A user requests a change and can compare or restore versions.
6. A user connects and disconnects an integration.
7. A user confirms a deployment and receives a deployment URL or actionable error.
8. A user cannot read, update, or deploy another user's project.

## 4. AI generation tests

- Keep representative prompts as version-controlled fixtures.
- Validate generated output structure and required files.
- Test malformed, incomplete, oversized, and adversarial model responses.
- Verify that tool calls require authorization and are schema-validated.
- Test timeouts, provider errors, retries, rate limits, and duplicate job submissions.
- Avoid asserting on exact free-form model wording unless the output is intentionally deterministic.
- Use mock providers for normal CI; reserve controlled live-provider checks for a separately approved suite.

## 5. Database and authorization tests

- Apply migrations to a clean test database.
- Verify foreign keys, uniqueness, and status constraints.
- Test RLS / ownership policies with at least two users and multiple projects.
- Verify that unauthorized users cannot read artifacts, prompts, integration metadata, or deployment records.
- Test deletion, retention, and restoration workflows.

## 6. Generated-code sandbox tests

- Attempt access to host files, environment variables, internal network addresses, and metadata endpoints.
- Verify CPU, memory, process, disk, and execution-time limits.
- Verify network egress policy and sandbox cleanup.
- Confirm preview jobs cannot access production credentials or unrelated projects.
- Test malicious filenames, archive traversal, oversized uploads, and unexpected file types.

## 7. CI quality gates

Suggested pull-request pipeline:

1. Install dependencies from the lockfile.
2. Run formatting check and lint.
3. Run TypeScript type-check.
4. Run unit and component tests.
5. Run integration tests against isolated services.
6. Run production build.
7. Run dependency and secret scanning.
8. Run selected Playwright smoke tests in a controlled environment.

Block merging when required checks fail. Document any intentionally skipped check and its owner.

## 8. Test data and environments

- Use synthetic test users and projects.
- Never copy production secrets or private customer data into local tests.
- Keep development, test, staging, and production credentials separate.
- Make test setup/teardown repeatable and safe.
- Use stable fixtures and clean up created cloud resources.

## 9. Definition of done

- [ ] Acceptance criteria are covered by tests or documented manual checks.
- [ ] Authorization and tenant-isolation tests pass.
- [ ] Error, loading, empty, and success states are tested.
- [ ] Relevant migrations are tested from a clean database.
- [ ] New integrations have failure and webhook tests.
- [ ] Security-sensitive changes receive review.
- [ ] CI passes and test gaps are documented.
