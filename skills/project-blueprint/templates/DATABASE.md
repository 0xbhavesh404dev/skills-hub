# Database Design

> **Purpose:** How data is stored and who can touch it.  
> **Status:** Living document — schema changes update this file in the same commit as the migration.

## 1. Database technology
Engine, hosting, ORM/query layer, and connection policy.

## 2. Design principles
Conventions for THIS project (naming, soft vs hard deletes, timestamps, UUIDs vs serials, denormalization policy).

## 3. Proposed entities
| Table | Purpose | Key columns |
|---|---|---|

One row per table; put full column details in per-table subsections (name, type, constraints, defaults).

## 4. Relationships
Explicit relationship list (A 1—N B, A M—N B via join table) with foreign keys.

## 5. Constraints and indexes
Unique constraints, check constraints, and indexes — with the query each index serves.

## 6. Authorization and row-level security
Who can read/write which rows; RLS policies or equivalent rules per table.

## 7. Migrations and operations
Migration tool, naming convention, and the rule that every schema change ships as a migration + an update to this file. Backup/restore approach.

## 8. Open decisions
Unresolved data-model questions awaiting the user.
