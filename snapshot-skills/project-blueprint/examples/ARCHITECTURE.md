# Architecture

> **Purpose:** High-level overview of the project structure, technology stack, and how the system connects.  
> **Status:** Reconstructed from the video preview. Validate all choices before implementation.

## 1. System overview

The preview shows this high-level flow:

```mermaid
flowchart LR
  C[Client<br/>Web / Mobile] --> F[Frontend<br/>Next.js / React]
  F -->|HTTPS API requests| B[Backend and APIs<br/>Supabase]
  B -->|JSON responses| F
  B --> A[Authentication]
  B --> P[Payments]
  B --> E[Email]
  B --> D[Deployment]
```

The client communicates with the frontend. The frontend calls backend APIs over HTTPS and receives JSON responses. The backend connects to authentication, payment, email, and deployment services.

## 2. Technology stack shown in the video

| Area | Technology shown |
|---|---|
| Frontend | Next.js 14, React, Tailwind CSS |
| Backend / data | Supabase: PostgreSQL, Auth, Storage, Edge Functions |
| Authentication | Clerk |
| Payments | Stripe |
| Email | Resend |
| Analytics | PostHog |
| Error monitoring | Sentry |
| Deployment | Vercel |
| Design | Figma |

**Important architecture decision:** the preview lists Supabase Auth as part of Supabase and separately lists Clerk as Authentication. Choose one canonical identity provider and document how its user IDs map to database records. Do not implement two competing login systems accidentally.

## 3. Proposed project structure

The preview shows this simplified structure. Adapt it to the actual repository rather than creating every directory automatically.

```text
my-app/
├── app/              # Next.js app routes and layouts
├── components/       # Reusable UI components
├── lib/              # Utilities and configurations
├── hooks/            # Custom React hooks
├── services/         # API and external-service clients
├── types/            # TypeScript types
├── public/           # Static assets
├── docs/             # Project documentation
├── .env              # Local environment variables (never commit secrets)
├── next.config.js    # Next.js configuration
├── package.json      # Dependencies and scripts
└── README.md         # Project overview and setup
```

## 4. Data flow

1. A user interacts with the frontend (Next.js).
2. Requests are sent to backend services (the preview names Supabase).
3. The backend processes authentication, database, storage, or other work.
4. A response is returned to the frontend.
5. The UI updates in real time where applicable.

Long-running AI generation, preview builds, and deployments should be represented as jobs with explicit states rather than holding an HTTP request open for the entire task.

## 5. External services

- **Authentication:** Clerk is named in the stack preview; confirm whether it replaces Supabase Auth.
- **Database and storage:** Supabase / PostgreSQL and Supabase Storage.
- **Payments:** Stripe.
- **Email:** Resend.
- **Analytics:** PostHog.
- **Error monitoring:** Sentry.
- **Deployment:** Vercel.
- **Design handoff:** Figma.

For every external service, document the owner, environment configuration, data exchanged, webhook handling, failure mode, and local-development approach.

## 6. Scalability and future considerations

The preview lists these considerations:

- Use modular architecture for easy feature addition.
- Implement caching (the preview names Redis) for better performance.
- Set up background jobs for long-running tasks.
- Monitor usage and set up alerts.
- Consider multi-region deployment as the user base grows.
- Keep the codebase maintainable and well-documented.

Treat these as design considerations, not evidence that the features are already implemented. Select infrastructure only when requirements and expected load justify it.

## 7. Architecture decisions to record

| Decision | Current status |
|---|---|
| Canonical authentication provider (Clerk or Supabase Auth) | **TODO — resolve** |
| AI model provider and model routing | **TODO** |
| Job queue / background worker | **TODO** |
| Generated-code sandbox and isolation boundary | **TODO — security critical** |
| Preview runtime and artifact storage | **TODO** |
| Deployment credential ownership | **TODO** |
| Tenant/project authorization strategy | **TODO** |
| Logging, telemetry, and retention | **TODO** |

Record consequential choices and alternatives in lightweight Architecture Decision Records (ADRs).
