# ADR-001: Mobile State Management & Routing

- **Status:** Accepted (MVP)
- **Date:** 2026-12-08
- **Deciders:** Project team

## Context
The Flutter client needs a simple, consistent approach to state management, dependency injection, and navigation that fits a small team and a modular feature-first structure.

## Decision
Use **GetX** for state management, dependency injection, and route management.

## Rationale
- Lightweight and already integrated in the codebase (`get` dependency, `GetMaterialApp` routing).
- Low boilerplate for a CRUD-heavy MVP (controllers + reactive state + simple DI).
- Keeps feature modules cohesive (`modules/<feature>/{views,controllers,bindings}`).

## Consequences
- **Positive:** fast iteration, minimal ceremony, consistent navigation/DI pattern.
- **Negative/Risks:** GetX mixes concerns; large apps can become harder to structure. Business logic must stay in services/controllers, not in widgets.
- **Mitigation:** keep widgets dumb, put API/state logic in controllers/services, and isolate networking/storage in `core/`.

## Alternatives considered
- **BLoC:** stronger separation and testability, but more boilerplate for the MVP timeline.
- **Riverpod/Provider:** solid options; rejected to avoid reworking the existing GetX-based scaffold.
