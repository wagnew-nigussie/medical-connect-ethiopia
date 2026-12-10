# API Contract (Summary)

**Base URL:** `/api/v1`  
**Content type:** `application/json`  
**Auth:** `Authorization: Bearer <accessToken>` for protected endpoints.  
**Live reference:** Swagger UI at `GET /api/v1/docs` (source: `backend/src/docs/swagger.js`).

## Response envelope

Success:
```json
{ "success": true, "data": { ... }, "meta": { "total": 0, "page": 1, "limit": 20, "totalPages": 1 } }
```

Error:
```json
{ "success": false, "error": { "code": "ERROR_CODE", "message": "Human readable message", "details": [] } }
```

## Endpoint groups (MVP)

### Health
- `GET /health` — service + DB health.

### Auth
- `POST /auth/register` — patient registration (phone or email + password).
- `POST /auth/login` — login (identifier + password) → tokens + user.
- `POST /auth/refresh` — rotate refresh token.
- `POST /auth/logout` — revoke refresh token.
- `POST /auth/forgot-password` — issue reset OTP (generic response; dev may return code).
- `POST /auth/reset-password` — reset with identifier + code + newPassword.
- `POST /auth/change-password` (auth) — change password.
- `GET /auth/me` (auth) — current user.
- `GET /auth/profile` (auth) — current user + role profile.
- `PATCH /auth/profile` (auth) — update own profile.

### Directory (public reads)
- `GET /regions`, `GET /cities?regionId=`, `GET /specialties`
- `GET /facilities` (filters: `cityId, regionId, type, specialtyId, search, page, limit`)
- `GET /facilities/:id`
- `GET /doctors` (filters: `specialtyId, facilityId, cityId, search, page, limit`)
- `GET /doctors/:id`

### Appointments
- `GET /appointments/slots?doctorId=&facilityId=&date=YYYY-MM-DD` — available slots.
- `POST /appointments` (patient) — create pending booking.
- `GET /appointments` (auth, role-scoped) — list own/facility/doctor appointments.
- `GET /appointments/:id` (participant) — detail.
- `PATCH /appointments/:id/confirm|reject|cancel|complete|no-show` (role rules apply).
- `POST /appointments/:id/reschedule` — reschedule.

### Notifications / Reviews / Complaints
- `GET /notifications`, `PATCH /notifications/:id/read`, `PATCH /notifications/read-all`
- `GET/POST /reviews`, `GET/PATCH /reviews/:id`
- `GET/POST /complaints`, `GET /complaints/:id`, `PATCH /complaints/:id/status` (admin/facility admin)

### Facility (admin role)
- `POST /facilities` — public facility + admin self-registration.
- `/facility-admin/facility` (GET/PUT), `/facility-admin/overview`
- `/facility-admin/departments` (GET/POST/PUT/DELETE)
- `/facility-admin/doctors` (GET/POST)
- `/facility-admin/hours` (GET/PUT), `/facility-admin/closures` (GET/POST/DELETE)

### Doctor (doctor role)
- `/doctor/profile` (GET/PATCH), `/doctor/overview`
- `/doctor/availability` (GET/POST/DELETE), `/doctor/time-off` (GET/POST/DELETE)

### System admin (sysadmin role)
- `GET /admin/overview`, `GET /admin/users`, `PATCH /admin/users/:id/status`
- `GET /admin/facilities`, `PATCH /admin/facilities/:id/verify`
- `GET /admin/doctors`, `PATCH /admin/doctors/:id/verify`
- `POST /admin/reference` (region/city/specialty)
- `GET /admin/audit-logs`

## Notes
- Status codes follow HTTP semantics (200/201/400/401/403/404/409/423/429/500).
- Booking integrity is enforced in the database (unique active slot, no overlapping patient bookings).
- The OpenAPI spec (`docs/api/openapi.yaml`) mirrors the core surface; when in doubt, prefer Swagger UI + route code.
