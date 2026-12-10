# Architecture Overview — Medical Connect Ethiopia

## 1. System context

Medical Connect Ethiopia is a mobile-first appointment management platform. A Flutter mobile client communicates with a stateless Node.js/Express REST API over HTTPS (JSON). The API persists data in PostgreSQL and emits in-app notifications (FCM delivery is a planned extension).

```
[ Flutter mobile app ]  --HTTPS/JSON-->  [ Express REST API ]  --SQL-->  [ PostgreSQL ]
        |                                       |
        |                                       +--> (FCM - planned)
        +-- secure token storage (device)
```

## 2. Actors and roles

| Role | Capabilities (MVP) |
|---|---|
| Patient | Register/login, manage profile, search facilities/doctors, view slots, book/cancel/reschedule, view history/notifications, review/complain |
| Doctor | Manage profile, availability & time-off, view/decide requests, complete/no-show |
| Facility admin | Register/manage facility, departments, onboard doctors, hours/closures, view/decide appointments |
| System admin | Manage users, verify facilities/doctors, reference data, audit/oversight |

RBAC is enforced at the route layer (`authenticate` + `authorize`) and re-checked in services for resource ownership (e.g., a doctor/facility admin may only act on their own appointments).

## 3. Backend architecture

**Style:** modular monolith, layered request flow.

```
route -> validator/middleware -> controller -> service -> repository -> db (knex/pg)
```

- **Routes** (`src/routes`): HTTP mapping and middleware composition.
- **Validators** (`src/validators`): request shape/semantics (express-validator).
- **Controllers** (`src/controllers`): translate HTTP <-> service calls, no business rules.
- **Services** (`src/services`): business rules, transactions, authorization checks, audit events.
- **Repositories** (`src/repositories`): SQL/Knex data access only.
- **Middleware** (`src/middleware`): auth (JWT), RBAC, validation, rate limiting, errors, audit.
- **Jobs** (`src/jobs`): scheduled pending-expiry and reminders.
- **Docs** (`src/docs`): Swagger/OpenAPI served at `/api/v1/docs`.

### Cross-cutting concerns
- **Auth:** bcrypt password hashes; short-lived access JWT + refresh token (rotated, stored hashed). Account lockout after repeated failed logins.
- **Errors:** centralized error handler returning `{ success: false, error: { code, message } }`.
- **Validation & safety:** express-validator, parameterized queries (Knex), helmet, CORS, rate limiting.
- **Audit:** security-relevant actions recorded to `audit_logs`.
- **Config:** environment-driven (`src/config/env.js`); fails fast on weak production secrets.

## 4. Data model (core)

Core entities: `users`, `patients`, `doctors`, `facility_administrators`, `facilities`, `departments`, `services`, `specialties`, `regions/cities`, `doctor_facilities`, `doctor_availability`, `doctor_time_off`, `appointments`, `appointment_status_history`, `notifications`, `reviews`, `complaints`, `refresh_tokens`, `otp_codes`, `audit_logs`, `system_config` (see `migrations/` for the authoritative schema).

**Key integrity rules (enforced in DB where critical):**
- One active (pending/approved) appointment per doctor+facility+slot (partial unique index).
- No overlapping active appointments per patient (exclusion constraint).
- Appointment status history retained (no physical delete of appointments).
- Rejection requires a reason; reschedule capped (business rules mirrored in services).

## 5. Mobile architecture

**Style:** feature-first, layered.

```
lib/
  app/        # bootstrapping, routing, bindings/middleware
  core/       # constants/theme, network (Dio), storage, errors, utils, widgets
  data/       # models, repositories, services (API clients)
  modules/    # feature UI + controllers (auth, directory, booking, appointments, ...)
  l10n/       # localization (en/am)
```

- **State/routing:** GetX (lightweight, consistent with current codebase).
- **Networking:** Dio with auth interceptor attaching the access token; refresh on 401 (to be hardened).
- **Storage:** secure storage for tokens; no secrets in source.
- **UX principle:** calm, trustworthy medical UI; clear loading/empty/error states.

## 6. Deployment (reference)

- **Local/dev:** Node + Postgres directly, or `docker compose up` (Postgres + API; migrations run on start).
- **Production (reference):** containerized API behind a reverse proxy (TLS), managed Postgres, secrets via environment/secret store, CI running tests on PRs.

## 7. Testing strategy

- **Backend:** Jest + Supertest integration tests against a real Postgres test DB; DB constraint/concurrency tests for booking integrity.
- **Mobile:** `flutter analyze` + widget/unit tests; CI enforces analyze/test.
- **Manual/E2E:** booking lifecycle and role flows verified against seeded demo accounts.

## 8. Known limitations / next steps

- FCM push delivery, full offline support, and Amharic localization are partial/planned.
- Web build notes a non-blocking wasm dry-run warning from `flutter_secure_storage_web` (JS build succeeds).
- Harden refresh-token rotation/expiry handling end-to-end and expand automated coverage for new role modules.
