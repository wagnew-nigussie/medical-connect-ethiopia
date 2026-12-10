# ADR-003: Appointment Slot Generation Strategy

- **Status:** Accepted (MVP)
- **Date:** 2026-12-08
- **Deciders:** Project team

## Context
Patients need to see available appointment times for a doctor at a facility. The system must prevent double-booking and handle time-off and pending reservations.

## Decision
Use **on-demand slot generation** (compute availability at read time) rather than persisting pre-generated slot rows.

- Availability windows come from `doctor_availability` (weekday/time/slot duration, per facility).
- Candidate slots are generated for the requested date and filtered against `doctor_time_off` and existing active appointments (`pending`/`approved`).
- A booking **reserves the slot** as `pending`. Concurrency is guarded by a transaction + advisory lock and DB constraints (partial unique index on active slot; patient-overlap exclusion).

## Rationale
- Avoids a background slot-expansion job and keeps availability rules (time-off, schedule edits) immediately consistent.
- Scales adequately for MVP volumes (per-doctor, per-day computation).
- Keeps the database as the final integrity guard against race conditions.

## Consequences
- **Positive:** simple mental model, no stale pre-generated slots, strong correctness via DB constraints.
- **Negative/Risks:** repeated computation on reads; requires careful indexing and query discipline as data grows.
- **Mitigation:** index appointment lookups, bound queries to a single day/doctor, and keep slot generation deterministic and unit-testable.

## Alternatives considered
- **Pre-generated slot table:** faster reads but complex to keep in sync with schedule/time-off changes and cancellations.
- **External scheduling service:** unnecessary for MVP scope.
