# Database ERD (Logical)

Authoritative schema: `backend/migrations/*.js`. This document summarizes the core entities and relationships.

## Core entities

- **users** (id, phone?, email?, password_hash, role, status, failed_attempts, locked_until)
  - role: `patient | doctor | facility_admin | sysadmin`
- **patients** (user_id PK/FK -> users) — 1:1 with a patient user
- **doctors** (id, user_id FK -> users, specialty_id, license_no, verification_status, bio)
- **facilities** (id, name, type, city_id, address, status, created_by/verified_by)
- **facility_administrators** (user_id PK/FK -> users, facility_id FK -> facilities) — admin belongs to a facility
- **doctor_facilities** (doctor_id, facility_id) — M:N doctor ↔ facility
- **regions** 1—N **cities** 1—N **facilities**
- **specialties** 1—N **doctors**
- **departments / services** belong to a **facility**

## Scheduling & appointments

- **doctor_availability** (doctor_id, facility_id, weekday, start_time, end_time, slot_minutes)
- **doctor_time_off** (doctor_id, start_at, end_at)
- **appointments** (id, patient_id -> patients.user_id, doctor_id, facility_id, slot_start, slot_end, status, reason/rejection/cancel/reschedule fields)
  - status: `pending | approved | rejected | cancelled | completed | no_show | expired`
- **appointment_status_history** (appointment_id, from_status, to_status, changed_by, reason, changed_at)

**Integrity (DB-enforced):**
- Unique active slot per (doctor, facility, slot_start) where status in (`pending`,`approved`).
- Exclusion constraint: no overlapping active appointments per patient.
- `slot_end > slot_start`, reschedule cap, rejection reason required when rejected.

## Engagement & system

- **notifications** (user_id, type, payload, read_at)
- **device_tokens** (user_id, fcm_token)
- **reviews** (appointment_id unique, patient_id, rating, doctor_rating, facility_rating, comment)
- **complaints** (user_id, subject/body, category, target_type/id, status, handled_by)
- **refresh_tokens** (user_id, token_hash, expires_at, revoked_at)
- **otp_codes** (user_id, purpose, code_hash, expires_at, consumed_at)
- **audit_logs** (actor/action/entity/meta/ip)
- **system_config** (key, value)

## Relationship sketch (text)

```
users 1--1 patients
users 1--1 doctors  >-- specialties
users 1--1 facility_administrators >-- facilities >-- cities >-- regions
doctors >--< facilities (doctor_facilities)
doctors 1--< doctor_availability / doctor_time_off
patients 1--< appointments >--1 doctors
appointments >--1 facilities
appointments 1--< appointment_status_history
appointments 1--0..1 reviews
users 1--< notifications / device_tokens / refresh_tokens / otp_codes / complaints
```
