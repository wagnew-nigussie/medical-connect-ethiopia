# Medical Connect Ethiopia

Medical Connect Ethiopia is a mobile-first healthcare appointment management system built as a final-year software engineering project. It connects **patients**, **doctors**, **facility administrators**, and **system administrators** through a secure REST API and a Flutter mobile application.

The project targets a real local workflow: patients can discover verified facilities and doctors, view availability, request appointments, and track status; providers manage requests and schedules; administrators verify providers and oversee the platform.

> **Scope note (MVP / academic):** This is a working MVP, not a production clinical system. Out of scope: payments, telemedicine, electronic medical records, prescriptions, ambulance dispatch, and insurance integration.

## Key features

- **Authentication & security:** patient registration/login, JWT access + refresh tokens, role-based access control (RBAC), account lockout on repeated failures, password reset (OTP) and password change.
- **Directory:** browse verified facilities and doctors by region/city/specialty with detail views.
- **Appointments (core workflow):** slot discovery, booking (pending reserves the slot), approve/reject/cancel/complete/no-show/reschedule, status history.
- **Provider tools:** doctor profile, availability windows & time-off; facility admin profile, departments, doctor onboarding, working hours & closures.
- **Administration:** user management, facility/doctor verification, reference data, audit logging.
- **Engagement:** in-app notifications, reviews (completed visits), complaints.

## Technology stack

| Layer | Technology |
|---|---|
| Mobile app | Flutter (Dart), Material 3, GetX, Dio, flutter_secure_storage |
| Backend API | Node.js, Express 5, REST, JWT |
| Database | PostgreSQL (Knex migrations & seeds) |
| Docs / testing | Swagger UI (OpenAPI), Jest + Supertest |
| DevOps | Docker / docker-compose, GitHub Actions CI |

## Repository structure

```
.
├── backend/                 # Express REST API
│   ├── migrations/          # Knex schema migrations
│   ├── seeds/               # Reference/demo seed data
│   ├── src/
│   │   ├── config/ routes/ controllers/ services/ repositories/
│   │   ├── middleware/ validators/ utils/ jobs/ docs/
│   │   └── app.js  server.js
│   └── tests/               # Jest + Supertest (db & integration)
├── mobile/                  # Flutter application
│   └── lib/ (app, core, modules, data, l10n)
├── docs/                    # SRS traceability, architecture, progress
├── docker-compose.yml       # Postgres + API
└── .github/workflows/       # CI (backend + mobile)
```

## Prerequisites

- Node.js **20+** and npm
- PostgreSQL **15+** (or Docker)
- Flutter **3.x** / Dart **3.x** (for the mobile app)

## Backend — run locally

1. **Create the database** (example):
   ```bash
   createdb medical_connect_ethiopia
   ```

2. **Configure environment:**
   ```bash
   cd backend
   cp .env.example .env
   # edit .env (DB_*, JWT_* secrets)
   ```

3. **Install, migrate, seed, run:**
   ```bash
   npm ci
   npm run migrate
   npm run seed        # optional demo data
   npm run dev         # http://localhost:5000
   ```

4. **Verify:** open `http://localhost:5000/api/v1/health` and API docs at `http://localhost:5000/api/v1/docs`.

### Backend tests

```bash
cd backend
# uses TEST_DATABASE_URL or DB_NAME; migrations run automatically in test setup
npm test
```

## Run with Docker (API + Postgres)

```bash
# from the repository root
export JWT_ACCESS_SECRET=$(openssl rand -hex 32)
export JWT_REFRESH_SECRET=$(openssl rand -hex 32)
docker compose up --build
```

The API will be available at `http://localhost:5000` (migrations run on container start). Configure the mobile app with `--dart-define=API_BASE_URL=http://<host>:5000/api/v1`.

## Mobile app (Flutter)

```bash
cd mobile
flutter pub get
flutter run --dart-define=API_BASE_URL=http://localhost:5000/api/v1
```

Useful commands:
```bash
flutter analyze
flutter test
flutter build apk --dart-define=API_BASE_URL=https://your-api.example.com/api/v1
```

## Demo accounts (after `npm run seed`)

| Role | Phone | Password |
|---|---|---|
| System admin | +251900000001 | Admin@123 |
| Facility admin | +251900000002 | Admin@123 |
| Doctor | +251900000003 | Doctor@123 |
| Patient | +251900000005 | Patient@123 |

> Change/remove seeded credentials for any non-local deployment.

## API overview

Base URL: `/api/v1` (JSON). Authenticated endpoints require `Authorization: Bearer <accessToken>`.

- `POST /auth/register`, `/auth/login`, `/auth/refresh`, `/auth/logout`
- `POST /auth/forgot-password`, `/auth/reset-password`, `POST /auth/change-password`
- `GET/PATCH /auth/me`, `GET/PATCH /auth/profile`
- `GET /regions`, `/cities`, `/specialties`, `/facilities`, `/facilities/:id`, `/doctors`, `/doctors/:id`
- `GET /appointments/slots`, CRUD/decisions under `/appointments`
- `GET/PATCH /notifications`, `/reviews`, `/complaints`
- `/facility-admin/*` (facility_admin), `/doctor/*` (doctor), `/admin/*` (sysadmin)

Full, current reference: **`/api/v1/docs`** (Swagger UI) and `docs/api/`.

## Security & data-handling notes

- Passwords hashed with bcrypt; JWT secrets required in production (startup fails on weak secrets).
- RBAC enforced at route layer and re-checked in services; ownership checks on resource access.
- Parameterized queries via Knex; request validation; rate limiting on API/auth.
- Audit logging for sensitive actions. No secrets committed (`.env` is gitignored).

## Documentation

- `docs/PROJECT_PROGRESS.md` — verified progress & change log
- `docs/architecture.md` — architecture overview
- `docs/traceability-matrix.md` — SRS-to-implementation mapping
- `docs/api/` — API contract / OpenAPI notes
- `docs/decisions/` — ADRs

## Team / academic context

Prepared as a 4th-year Software Engineering final-year project (2026). See the SRS for full requirements, roles, and business rules.

## License

Academic project. No commercial license granted unless stated by the authors.
