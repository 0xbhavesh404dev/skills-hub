# Testing Strategy

> **Purpose:** How changes are verified. No change is done until its tests pass.  
> **Status:** Living document — new tests and gates are recorded here.

## 1. Goals
What confidence this test suite must give, and what it deliberately does not cover.

## 2. Test levels
| Level | Tool | Scope | Where it lives |
|---|---|---|---|
| unit | … | functions/components | … |
| integration | … | API + DB | … |
| e2e | … | critical journeys | … |

## 3. Critical user journeys
The flows that must never break (from PRD's user stories) — each with its e2e test location.

## 4. Feature-specific tests
Per-domain test sections (auth, payments, file handling, AI features…), added as features land.

## 5. Database and authorization tests
Schema constraints, RLS/permission policies, migration up/down.

## 6. Security tests
The SECURITY.md release checklist expressed as automated checks.

## 7. CI quality gates
Exact pipeline steps and pass requirements (lint, typecheck, tests, build).

## 8. Test data and environments
Fixtures, factories, seed data, and how test isolation is achieved.

## 9. Definition of done
The checklist a task must satisfy — including "affected blueprint docs updated".
