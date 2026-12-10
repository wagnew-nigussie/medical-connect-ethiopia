# Traceability Matrix (SRS → Implementation)

This matrix maps the main SRS areas to the implemented (or planned) components. Status reflects the repository state on 2026-12-10.

**Legend:** ✅ implemented (MVP) · 🟡 partial · ⏳ planned · ➖ N/A for MVP

| SRS / Feature area | Key requirements (summary) | Backend (API / data) | Mobile (Flutter) | Status |
|---|---|---|---|---|
| Auth & accounts | Register/login/logout, JWT+refresh, RBAC, lockout, password reset/change, profile (FR-AUT, NFR-SEC) | `/auth/register,login,refresh,logout,me,profile,forgot-password,reset-password,change-password`; `users/patients/refresh_tokens/otp_codes`; auth middleware + rate limit | Splash + login, secure token storage, session restore; register/reset/profile screens to complete | 🟡 |
| Reference data & directory | Regions/cities/specialties, facility & doctor search/detail (FR-PAT directory, FR-SYS ref data) | `/regions,/cities,/specialties,/facilities,/facilities/:id,/doctors,/doctors/:id` | Home + directory browsing & facility detail | 🟡 |
| Slot discovery & booking | View slots, request appointment, pending reserves slot, conflict prevention (FR-PAT, FR-GEN-01/04, BR-07..11) | `GET /appointments/slots`, `POST /appointments`; DB unique/exclusion constraints; pending-expiry job | Appointment list; booking/slot selection UI to complete | 🟡 |
| Appointment decisions & lifecycle | Approve/reject (reason), cancel, complete, no-show, reschedule, history (FR-DOC/FAC/PAT) | `/appointments/:id/confirm,reject,cancel,complete,no-show,reschedule`, status history | Status display; role action UIs (doctor/facility) to complete | 🟡 |
| Doctor module | Profile, availability, time-off, own appointments (FR-DOC) | `/doctor/profile,overview,availability,time-off` + appointments scoping | Doctor dashboard pending | 🟡 |
| Facility admin module | Facility profile, departments, doctor onboarding, hours/closures, appointments (FR-FAC) | `/facility-admin/*`, `POST /facilities` (self-register) | Facility-admin dashboard pending | 🟡 |
| System admin | User mgmt, verify facility/doctor, reference data, audit/overview (FR-SYS) | `/admin/users,facilities,doctors,reference,audit-logs,overview` + verify endpoints | Admin dashboard pending | 🟡 |
| Notifications | In-app list/read; push delivery (FR-PAT-12, FR-GEN-02) | `/notifications`, `device_tokens`, jobs/reminders; FCM config placeholder | Notifications screen (list) | 🟡 |
| Reviews & complaints | Review completed visit, submit/track complaints (FR-PAT-13/14) | `/reviews`, `/complaints` (+ status updates) | UI forms pending | 🟡 |
| Security & privacy | TLS, hashing, JWT, RBAC, validation, audit, minimal data (NFR-SEC/PRV) | helmet, bcrypt, JWT, RBAC/ownership, validation, rate limit, audit logs | Secure token storage, no secrets in code | ✅ |
| Reliability & data integrity | No double-booking, consistent status, backups (NFR-REL/BKP) | DB constraints + transactions; migration-based schema | Graceful loading/error states | ✅ |
| Performance/usability/compatibility | Responsive API, usable on Android, clear errors (NFR-PERF/USA/CMP) | Pagination, indexed queries, health endpoint | Material 3, responsive layouts | 🟡 |
| Localization & accessibility | English/Amharic, readable UI (NFR-ACC/USA) | Message/data ready | `l10n` scaffolding; Amharic strings/flows to complete | ⏳ |
| FCM push notifications | Device token + push (FR-GEN-02) | `device_tokens` table, config placeholder | Integration pending | ⏳ |
| Offline / QR / reports | Optional SRS items | — | — | ➖ / ⏳ |

## Notes
- The authoritative API contract is the running Swagger UI at `/api/v1/docs` and the route/validator code.
- DB-enforced rules (slot uniqueness, overlap exclusion, status constraints) are the source of truth for booking integrity.
- "Partial" items have working backend endpoints and/or a basic mobile screen but need end-to-end UI flows, polish, or expanded tests.
