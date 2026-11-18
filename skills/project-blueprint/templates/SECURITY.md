# Security Requirements

> **Purpose:** Non-negotiable security rules. No agent or developer may bypass this file.  
> **Status:** Living document — any change to auth, secrets, or exposure updates it.

## 1. Security objectives
What this product must protect (user data, credentials, payments, generated content…), in priority order.

## 2. Identity and access control
Auth method, session/token policy, password rules (hashing algorithm, complexity), MFA, role model and what each role may do.

## 3. Secrets and credentials
Where secrets live (env/secret manager — never in code or client bundles), rotation policy, least privilege, short-lived credentials. Agents never receive production credentials by default.

## 4. Code isolation / sandboxing
How untrusted or generated code is isolated (execution environment, timeouts, network policy) — applies directly to AI-generated code.

## 5. Data protection
Encryption at rest and in transit, PII inventory, retention and deletion rules, logging redaction.

## 6. Application and API security
Input validation, output encoding, CSRF/CORS, rate limiting, file-upload rules, dependency vulnerability policy.

## 7. AI-specific risks
Prompt injection, tool/file access scoping, treating repository content and tool output as untrusted, approval requirements for consequential actions (deployments, destructive DB ops, credential changes, purchases, external messages).

## 8. Monitoring and incident response
What is logged, alerts, and the first steps when something looks compromised.

## 9. Release checklist
The security gates every change must pass before merge/deploy.
