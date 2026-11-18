# Security Requirements

> **Status:** Starter template. The video lists `SECURITY.md` but does not show its contents. These controls are proposed for an AI-powered app-generation platform and must be reviewed against the actual implementation and threat model.

## 1. Security objectives

Protect user accounts, project data, generated source code, integration credentials, deployment credentials, billing data, and platform infrastructure. Enforce tenant isolation and prevent generated code or untrusted prompts from gaining unintended access.

## 2. Identity and access control

- Select one canonical identity provider (the architecture preview mentions both Clerk and Supabase Auth; resolve this before implementation).
- Require server-side authorization for every project, generation, artifact, integration, and deployment operation.
- Deny access by default. Verify ownership or membership and role on each request.
- Use least-privilege roles for users, support staff, service accounts, and automated agents.
- Require multi-factor authentication for privileged operational accounts where supported.
- Rotate and revoke sessions and credentials when compromise is suspected.

## 3. Secrets and credentials

- Never commit API keys, tokens, private keys, passwords, or production `.env` files.
- Keep privileged keys server-side; never expose service-role keys in browser code.
- Store provider credentials in a managed secret store or encrypted server-side vault.
- Redact secrets from logs, traces, analytics, error messages, and generated documentation.
- Support revocation, rotation, and disconnect for user-connected integrations.
- Use separate credentials and accounts for development, staging, and production.

## 4. Generated-code isolation

Generated code is untrusted input. Do not execute arbitrary generated code with access to the application host, production database, internal network, or deployment secrets.

- Build and run previews in isolated, short-lived sandboxes.
- Apply CPU, memory, disk, process, and execution-time limits.
- Restrict network egress; block access to cloud metadata services and private/internal address ranges.
- Mount only the files and credentials required for that job.
- Use non-root execution and read-only base images where feasible.
- Destroy or reset the sandbox after the job and retain only approved artifacts.
- Require explicit user confirmation before deployment or other irreversible external actions.

## 5. Data protection

- Use TLS for data in transit and encryption at rest through managed infrastructure.
- Minimize collected personal data and define retention periods.
- Restrict access to prompts, source code, logs, and uploaded files.
- Provide appropriate data export and deletion processes.
- Do not send sensitive user data to model providers or analytics systems unless necessary, disclosed, and authorized.

## 6. Application and API security

- Validate and normalize all input on the server.
- Apply rate limits and quotas to authentication, generation, upload, and deployment endpoints.
- Protect state-changing browser requests against CSRF where applicable.
- Configure CORS narrowly; use secure, HTTP-only, SameSite cookies where cookie sessions are used.
- Use secure upload handling: size/type limits, file scanning where appropriate, and safe storage locations.
- Verify webhook signatures and implement replay protection / idempotency.
- Use parameterized database queries and context-appropriate output encoding.

## 7. AI-specific risks

- Treat user prompts, imported files, repository content, and tool output as untrusted data.
- Do not let prompt content override system authorization or security controls.
- Require permission checks before agents read files, call tools, access integrations, or deploy.
- Validate structured model output before using it in commands, SQL, configuration, or code execution.
- Prevent secrets and private project content from being included in prompts unless explicitly required.
- Log agent actions and approvals without logging secrets.

## 8. Monitoring and incident response

- Use the Sentry / logging stack named in the architecture, with sensitive-field redaction.
- Alert on suspicious authentication activity, repeated authorization failures, unusual usage, and deployment anomalies.
- Maintain an incident response owner, escalation path, credential-revocation steps, and recovery procedure.
- Preserve relevant audit records while respecting retention and privacy requirements.

## 9. Release checklist

- [ ] Authentication provider and user-ID mapping are documented.
- [ ] Authorization tests cover cross-user and cross-project access.
- [ ] RLS policies are enabled and tested where applicable.
- [ ] No secrets are present in source control or client bundles.
- [ ] Generated-code sandbox boundary has been reviewed and tested.
- [ ] Rate limits, quotas, and webhook verification are enabled.
- [ ] Backups and restore procedures have been tested.
- [ ] Logs and telemetry redact credentials and sensitive content.
- [ ] Deployment requires explicit authorization and approval.
- [ ] Dependency and container-image vulnerability checks are part of CI.
