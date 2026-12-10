# ADR-002: Database Migrations & Access Layer

- **Status:** Accepted
- **Date:** 2026-12-08
- **Deciders:** Project team

## Context
The system requires a relational schema with strong integrity constraints (enums, partial unique indexes, exclusion constraints) and reproducible setup across dev/test/CI.

## Decision
Use **PostgreSQL** as the database and **Knex** for migrations, seeds, and query building.

## Rationale
- PostgreSQL natively supports the constraints needed for booking integrity (partial unique indexes, `tstzrange` exclusion constraints, enums).
- Knex provides versioned migrations/seeds and a thin, transparent query builder (easy to review raw SQL when needed).
- Works well with Jest/Supertest integration tests against a real database.

## Consequences
- **Positive:** explicit SQL control, portable migrations, deterministic CI/test setup.
- **Negative/Risks:** more manual query work than a full ORM; developers must keep migrations consistent.
- **Mitigation:** keep DB access in repositories, enforce constraints in migrations (source of truth), and run migrations in CI.

## Alternatives considered
- **Prisma/Sequelize/TypeORM:** higher-level modeling, but less direct for Postgres-specific constraints used by the booking rules.
- **Raw SQL only:** maximal control but poorer migration ergonomics.
