# Architecture

> **Purpose:** How the system actually works — record reality, not aspirations.  
> **Status:** Living document — update in the same change that alters the system.

## 1. System overview
A short narrative plus a simple diagram (ASCII or mermaid) of the major pieces.

## 2. Technology stack
| Layer | Technology | Version | Why |
|---|---|---|---|
| frontend | … | … | … |
| backend | … | … | … |
| database | … | … | … |
| hosting | … | … | … |

## 3. Project structure
The real directory tree with one line per top-level directory explaining what lives there.

## 4. Data flow
Request lifecycle: client → API → service → DB, including auth checks and async jobs.

## 5. External services
Every third-party integration: what it's for, where its credentials live (reference SECURITY.md, never the values), and what breaks without it.

## 6. Scalability and future considerations
Known limits and the planned path past them.

## 7. Architecture decisions to record
| Date | Decision | Alternatives considered | Reason |
|---|---|---|---|

Append an entry whenever a between-options choice is made.
