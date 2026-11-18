# Database Design

> **Status:** Starter template. The video lists `DATABASE.md` but does not show its contents. This proposal is based on the AI App Builder product description and the Supabase / PostgreSQL stack visible in `ARCHITECTURE.md`; it is not an extraction of the hidden original file.

## 1. Database technology

The architecture preview names **Supabase (PostgreSQL, Auth, Storage, Edge Functions)**. Use PostgreSQL as the relational source of truth unless the implementation team approves a different design.

## 2. Design principles

- Every user-owned record must have an explicit owner or tenant relationship.
- Enforce authorization at the API and database layers; do not rely only on frontend filtering.
- Use foreign keys, unique constraints, and check constraints for data integrity.
- Store timestamps in UTC and use `created_at` / `updated_at` consistently.
- Keep secrets out of ordinary application tables and never return them to the browser.
- Store generated artifacts in object storage; keep metadata and references in PostgreSQL.
- Define retention, deletion, and backup policies before production launch.

## 3. Proposed entities

These are suggested entities to validate against actual workflows.

| Entity | Purpose | Important fields (proposed) |
|---|---|---|
| `profiles` | App-specific user profile | `id`, `display_name`, `created_at`, `updated_at` |
| `projects` | A user's app-building project | `id`, `owner_id`, `name`, `description`, `status`, timestamps |
| `project_members` | Optional collaboration | `project_id`, `user_id`, `role`, timestamps |
| `generations` | AI generation jobs and status | `id`, `project_id`, `requested_by`, `status`, `prompt`, `started_at`, `completed_at`, `error_code` |
| `project_versions` | Version history | `id`, `project_id`, `version_number`, `artifact_uri`, `created_by`, `created_at` |
| `integrations` | Connected provider metadata | `id`, `project_id`, `provider`, `status`, `secret_reference` |
| `deployments` | Deployment history | `id`, `project_id`, `version_id`, `provider`, `status`, `deployment_url`, timestamps |
| `usage_events` | Metering and analytics events | `id`, `user_id`, `project_id`, `event_type`, `quantity`, `occurred_at` |

## 4. Relationships

```mermaid
erDiagram
  PROFILES ||--o{ PROJECTS : owns
  PROFILES ||--o{ PROJECT_MEMBERS : joins
  PROJECTS ||--o{ PROJECT_MEMBERS : has
  PROJECTS ||--o{ GENERATIONS : requests
  PROJECTS ||--o{ PROJECT_VERSIONS : contains
  PROJECTS ||--o{ INTEGRATIONS : connects
  PROJECTS ||--o{ DEPLOYMENTS : has
  PROJECT_VERSIONS ||--o{ DEPLOYMENTS : deploys
  PROFILES ||--o{ USAGE_EVENTS : generates
  PROJECTS ||--o{ USAGE_EVENTS : records
```

## 5. Constraints and indexes to consider

- `projects.owner_id` references the canonical identity mapping.
- `project_members` has a unique constraint on (`project_id`, `user_id`).
- `project_versions` has a unique constraint on (`project_id`, `version_number`).
- Add indexes for common filters such as project owner, project status, generation status, and deployment status.
- Use idempotency keys for externally-triggered job creation and webhook processing.
- Use appropriate check constraints for enumerated statuses and non-negative usage quantities.

## 6. Authorization and row-level security

- Enable Row Level Security (RLS) on user- or project-scoped tables when using Supabase.
- Define policies for read, insert, update, and delete separately.
- Verify project membership and role for collaborative access.
- Service-role credentials must remain server-side and must not be embedded in browser bundles.
- Test policies using separate users and projects, including unauthorized access attempts.

## 7. Migrations and operations

- Keep schema changes in version-controlled migrations.
- Apply migrations in development and staging before production.
- Back up the database and test restoration regularly.
- Define retention and deletion behavior for prompts, generated source, logs, and usage events.
- Document data export and account deletion workflows.

## 8. Open decisions

- Confirm whether users, organizations, or workspaces are the tenancy boundary.
- Confirm the authentication provider and canonical user ID mapping.
- Decide how source files and build artifacts are stored and versioned.
- Decide whether prompts and generated output are retained, and for how long.
- Define metering units, billing linkage, and event retention.
- Define soft-delete versus hard-delete rules and backup retention.
