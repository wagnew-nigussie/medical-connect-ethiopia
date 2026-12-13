# Final-Year Project Presentation

Slide deck outline and live-demonstration script for Medical Connect Ethiopia.
Convert to slides (PowerPoint/Beamer/reveal.js) as-is; each heading = one slide.

> Screenshots were rendered from the real Flutter views at phone size
> (test-font renders — layout and branding are accurate).
> See `docs/screenshots/`: `login.png`, `doctor_dashboard.png`,
> `facility_admin.png`, `sysadmin.png`. ER diagram: `docs/db/erd.png`
> (source `docs/db/erd.dot`). API reference: `docs/api/openapi.yaml`
> (Swagger UI at `http://localhost:5000/api/docs`).

---

## Slide 1 — Title
**Medical Connect Ethiopia** — Digital Healthcare Appointment Platform
Tagline: *Expert care, connected.* (Yemedhnat Internal Medicine Clinic use case)
Team / institution / date placeholders.

## Slide 2 — Problem
- Patients physically travel between hospitals/clinics to find a doctor and ask about availability.
- No single directory of facilities and verified doctors across Ethiopia.
- Appointments are paper/phone based; no-shows and double-bookings are untracked.
- Facility administrators have no digital channel to manage schedules or closures.

## Slide 3 — Objectives
1. One searchable directory of hospitals, clinics, health centers and verified doctors.
2. End-to-end appointment workflow: discover → slots → book → doctor decision → visit → review.
3. Role-based dashboards for patients, doctors, facility administrators, system administrators.
4. Notifications, reminders, reviews, complaints, audit logging.
5. English + Amharic interface.

## Slide 4 — System Architecture (see `docs/architecture.md`)
```
Flutter mobile app (GetX, Dio, flutter_secure_storage)
        │  REST/JSON, JWT Bearer (refresh rotation)
Node.js/Express API ── PostgreSQL 16 (transactions, constraints)
        ├── node-cron-style jobs: pending-expiry, 24h reminders
        └── Swagger UI /api/docs, Winston logs, audit_logs table
```
Docker Compose for one-command backend + database.

## Slide 5 — Data Model (see `docs/db/erd.png`)
27 tables: users/patients/doctors/facilities core, doctor↔facility M:N,
availability & time-off, facility hours/closures, appointments with status
history, reviews, complaints, notifications, refresh tokens, OTP codes, audit log.

## Slide 6 — Authentication & Security
- Phone/e-mail + bcrypt password, JWT access token (30m) + rotating refresh token (7d) stored in the OS keystore (flutter_secure_storage).
- Account lockout after 5 failed logins; password reset via OTP code (hashed at rest, never logged).
- RBAC on every route; per-role data scoping in repositories; express-validator input validation; helmet + CORS allow-list; rate limiting on auth endpoints.

## Slide 7 — Patient Experience
Directory search/filter (type, city, region, specialty) → facility details with
departments and its doctors → doctor profile → free slots generated from real
availability minus bookings/time-off → booking → status tracking,
cancel/reschedule, in-app notifications, post-visit rating, complaint filing.

## Slide 8 — Doctor Dashboard (`docs/screenshots/doctor_dashboard.png`)
Profile editing, assigned facilities, weekly availability + time-off management,
appointment requests with confirm/reject (reason required)/complete/no-show.

## Slide 9 — Facility Administrator (`docs/screenshots/facility_admin.png`)
Facility profile, departments, doctor onboarding, operating hours per weekday,
temporary closures, facility appointment decisions, overview statistics.

## Slide 10 — System Administrator (`docs/screenshots/sysadmin.png`)
Platform counts, doctor/facility verification workflow, user suspension,
complaint handling (open → in_review → resolved/dismissed), audit log viewer,
reference-data management (regions/cities/specialties).

## Slide 11 — Database Integrity & Concurrency
- Overlapping-appointment exclusion constraint + transactional booking:
  concurrent requests for the same slot produce exactly one success + one 409.
- Partial unique index on active appointments; FK constraints throughout;
  10 migrations, all tested.

## Slide 12 — Testing & Verification
- Backend: 7 suites / 20 integration tests (auth+RBAC, directory, appointments, admin, feedback, DB constraints, booking concurrency) — **20/20 passing**.
- Mobile: `flutter analyze` 0 errors; 7 widget/unit tests passing, incl. payload-compatibility tests for real backend responses.
- End-to-end HTTP smoke against seeded DB: register/login → search → slots → book → doctor confirms → reviews/complaints (21+ checks).

## Slide 13 — Challenges Encountered
- API contract mismatches between app and backend (paths, pagination shape, DECIMAL-as-string) — fixed with defensive parsing + contract tests.
- Session persistence: replaced in-memory token stub with OS keystore storage.
- Verification queues and complaint state machine designed to be append-only/audited.

## Slide 14 — Limitations & Future Work
- FCM push delivery (device-token table ready; in-app notification inbox shipped).
- Payments, telemedicine/video visits, insurance integration.
- Amharic coverage for secondary screens; offline mode.

## Slide 15 — Conclusion / Q&A

---

# Live Demonstration Script (5 minutes)

Prereq: `docker compose up -d` (or local PG), `npm run migrate && npm run seed`,
backend on `:5000`, app on emulator/device with
`--dart-define=API_BASE_URL=http://10.0.2.2:5000/api/v1` (Android emulator).

Seeded accounts: patient `+251900000005 / Patient@123`,
doctor `+251900000004 / Doctor@123` (Dr. Dawit Alemu),
facility admin `+251900000002 / Admin@123`, sysadmin `+251900000001 / Admin@123`.

1. **Patient**: login → Home shows facility cards → Directory: filter hospitals
   in Addis Ababa → Bethel General Hospital → see doctors + General Medicine
   department → Dr. Dawit Alemu → pick a free slot → Book → appointment appears
   as *Pending*; open Notifications (empty so far).
2. **Doctor**: logout/login as doctor → dashboard shows the pending request →
   Confirm → logout.
3. **Patient**: login → appointment now *Approved*; notification received.
   Switch language to አማርኛ in Profile → navigation labels change.
4. **Doctor** completes the visit → **patient** rates it (stars + comment) and
   files a complaint about waiting time from the appointment screen.
5. **Facility admin**: login → overview counts, approve/reject queue,
   add a department, set Friday hours, add a closure date.
6. **Sysadmin**: login → pending verifications tab, Complaints tab shows the
   patient's complaint → In review → Resolve; Audit tab shows the trail of
   every action just performed; create a new Region in Reference tab.
7. Close with the automated test result: `npm test` → 20/20, `flutter test` → passing.
