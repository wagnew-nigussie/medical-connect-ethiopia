# ADR-001: Use PostgreSQL as Primary Database

## Status
Accepted

## Context
The Medical Connect Ethiopia platform requires a robust, relational database to handle complex healthcare data including users, appointments, facilities, doctors, reviews, and audit logs. The system needs ACID compliance for appointment booking concurrency, complex queries with joins, and geospatial queries for location-based facility search.

## Decision
We will use PostgreSQL 16 as the primary database with the following extensions:
- `uuid-ossp` for UUID generation
- `pgcrypto` for encryption functions
- `postgis` for geospatial queries (future enhancement)

## Consequences
### Positive
- Mature, battle-tested relational database
- Excellent JSON support for flexible data
- Strong ecosystem and community
- Supports complex queries, transactions, and constraints
- PostGIS enables location-based features
- Horizontal scaling via read replicas

### Negative
- Requires operational expertise for production
- Vertical scaling limits (mitigated by read replicas)
- More complex than document databases for simple use cases

## Alternatives Considered
- **MongoDB**: Good for flexible schemas but lacks ACID transactions across documents needed for appointment concurrency
- **MySQL**: Solid alternative but PostgreSQL has better JSON support and PostGIS
- **CockroachDB**: Distributed SQL but adds operational complexity for current scale

---

# ADR-002: Use JWT with Refresh Token Rotation for Authentication

## Status
Accepted

## Context
The system needs secure, stateless authentication for both mobile app and web clients. Traditional session-based auth doesn't scale well and creates server affinity requirements.

## Decision
Implement JWT-based authentication with:
- Short-lived access tokens (15 minutes)
- Long-lived refresh tokens (7 days) with rotation
- Refresh tokens stored in database with revocation support
- Tokens transmitted via Authorization header (Bearer)
- HttpOnly cookies as fallback for web

## Consequences
### Positive
- Stateless, horizontally scalable
- Refresh token rotation prevents token replay attacks
- Short access token lifetime limits exposure
- Database-stored refresh tokens allow instant revocation
- Works well with mobile app secure storage

### Negative
- More complex than simple JWT
- Requires secure token storage on client
- Token rotation adds latency on refresh

## Alternatives Considered
- **Session/Cookie based**: Requires sticky sessions or shared session store
- **OAuth 2.0 / OIDC**: Overkill for first-party clients, adds external dependency
- **PASETO**: Modern alternative but less ecosystem support

---

# ADR-003: Use Knex.js as Query Builder (Not Full ORM)

## Status
Accepted

## Context
The team needs a balance between type safety, query flexibility, and performance. Full ORMs like Sequelize or TypeORM add abstraction overhead and can generate inefficient queries.

## Decision
Use Knex.js as a query builder with:
- Raw SQL for complex queries
- Migration system for schema management
- Seed system for test data
- Connection pooling built-in
- TypeScript types generated from schema (optional)

## Consequences
### Positive
- Close to SQL, full control over queries
- Lightweight, minimal abstraction overhead
- Excellent migration system
- Good TypeScript support
- Easy to debug and optimize

### Negative
- No automatic entity mapping
- Manual query building for complex relations
- No built-in validation layer

## Alternatives Considered
- **Prisma**: Great DX but adds runtime overhead and less query control
- **TypeORM**: Heavy, magic behavior, migration issues
- **Sequelize**: Similar issues to TypeORM
- **Raw pg driver**: Too low-level, no migration support

---

# ADR-004: Use GetX for Flutter State Management

## Status
Accepted

## Context
The Flutter mobile app needs reactive state management with dependency injection, routing, and minimal boilerplate. The team is small and needs rapid development.

## Decision
Use GetX for:
- State management (reactive controllers)
- Dependency injection (bindings)
- Navigation (named routes with middleware)
- Internationalization (future)
- Local storage utilities

## Consequences
### Positive
- All-in-one solution reduces dependencies
- Reactive programming with minimal code
- Built-in DI with lazy loading
- Simple navigation API
- Good performance (no context needed)
- Large community and documentation

### Negative
- Opinionated, less "Flutter-native" patterns
- Global state can lead to tight coupling
- Less compile-time safety than Riverpod/Bloc
- Some consider it "magic"

## Alternatives Considered
- **Riverpod**: Compile-time safe, more boilerplate
- **Bloc/Cubit**: Explicit, scalable, more verbose
- **Provider**: Simple but limited for complex apps
- **MobX**: Reactive but requires code generation

---

# ADR-005: Use Dio for HTTP Client in Flutter

## Status
Accepted

## Context
The mobile app needs a robust HTTP client with interceptors, request/response transformation, and error handling.

## Decision
Use Dio with:
- Interceptors for auth, logging, error handling
- Automatic token refresh on 401
- FormData support for file uploads
- Timeout configuration
- Cancel tokens for request cancellation

## Consequences
### Positive
- Feature-rich, battle-tested
- Excellent interceptor system
- Good TypeScript/Dart support
- Handles edge cases well

### Negative
- Larger bundle size than http package
- More configuration options (complexity)

## Alternatives Considered
- **http package**: Standard library, minimal features
- **Chopper**: Retrofit-like, code generation overhead
- **GraphQL/Apollo**: Overkill for REST API

---

# ADR-006: Use Express 5 with Modular Architecture

## Status
Accepted

## Context
The backend needs a modern Node.js framework with good middleware support, performance, and maintainability for a team of 2-3 developers.

## Decision
Use Express 5 (latest) with:
- Modular route/controller/service structure
- Centralized error handling middleware
- Request validation middleware
- Rate limiting middleware
- Helmet for security headers
- CORS configuration

## Consequences
### Positive
- Mature, huge ecosystem
- Minimal opinionation, flexible
- Express 5 has better Promise support
- Easy to find developers
- Excellent middleware ecosystem

### Negative
- No built-in structure (need discipline)
- Callback-style middleware (though Express 5 improves this)
- Less opinionated than NestJS/Fastify

## Alternatives Considered
- **Fastify**: Better performance, schema-based, smaller ecosystem
- **NestJS**: Opinionated, decorators, steeper learning curve
- **Hono**: Lightweight, edge-ready, newer ecosystem
- **Koa**: Similar to Express, smaller community

---

# ADR-007: Use Redis for Caching and Rate Limiting

## Status
Accepted

## Context
The system needs distributed caching for reference data, session management, and rate limiting across multiple backend instances.

## Decision
Use Redis 7 for:
- Reference data caching (regions, cities, specialties)
- Rate limiting counters (sliding window)
- Session/token blacklist (optional)
- Background job queue (BullMQ) - future

## Consequences
### Positive
- Sub-millisecond latency
- Rich data structures (sorted sets for rate limiting)
- Pub/Sub for cache invalidation
- Persistence options (AOF/RDB)
- Cluster mode for scaling

### Negative
- Additional infrastructure component
- Memory-limited (plan capacity)
- Data loss risk if not persisted properly

## Alternatives Considered
- **In-memory (Map)**: Doesn't work across instances
- **Memcached**: Simpler but fewer data structures
- **Database-based**: Too slow for rate limiting
- **Cloudflare Workers KV**: Vendor lock-in

---

# ADR-008: Use Docker for Containerization

## Status
Accepted

## Context
The application needs consistent environments across development, staging, and production with easy deployment and scaling.

## Decision
Use Docker with:
- Multi-stage builds for smaller images
- docker-compose for local development
- Separate containers for backend, database, redis
- Health checks for orchestration
- Non-root user in containers

## Consequences
### Positive
- Environment consistency
- Easy CI/CD integration
- Horizontal scaling ready
- Dependency isolation
- Standard deployment artifact

### Negative
- Added complexity for simple deployments
- Image size management
- Database in container not ideal for production (use managed service)

## Alternatives Considered
- **Bare metal/VM**: Harder to scale and reproduce
- **Kubernetes**: Overkill for current scale
- **Serverless (Vercel/Netlify)**: Not suitable for long-running connections
- **Podman**: Drop-in replacement, less ecosystem

---

# ADR-009: Database Migration Strategy with Knex

## Status
Accepted

## Context
Schema changes need to be versioned, reviewable, and safely deployable across environments.

## Decision
Use Knex migrations with:
- Timestamped migration files (YYYYMMDDHHMMSS_name.js)
- Up/down functions for rollback
- Separate migration directories per environment
- CI runs migrations on test database
- Production migrations require manual approval

## Consequences
### Positive
- Version controlled schema changes
- Rollback capability
- Reviewable in PRs
- Works with Knex CLI

### Negative
- Manual migration writing
- Down migrations often untested
- Data migrations need care

## Alternatives Considered
- **Prisma Migrate**: Tied to Prisma ORM
- **Flyway/Liquibase**: Java-centric, separate tool
- **Manual SQL scripts**: No versioning, error-prone

---

# ADR-010: Appointment Concurrency Control via Database Constraints

## Status
Accepted

## Context
Multiple patients may simultaneously attempt to book the same appointment slot. The system must guarantee only one booking succeeds.

## Decision
Use database-level unique constraint on (doctor_facility_id, slot_start, status) where status IN ('pending', 'approved') combined with:
- SELECT FOR UPDATE in transaction (pessimistic locking)
- Or optimistic locking with version column
- Application-level retry with exponential backoff

## Consequences
### Positive
- Guaranteed consistency (ACID)
- Simple to understand and implement
- No distributed locking needed
- Works across multiple app instances

### Negative
- Database contention under high load
- Serializes concurrent bookings for same slot
- Requires careful transaction management

## Alternatives Considered
- **Redis distributed lock**: Adds complexity, potential for split-brain
- **Application-level mutex**: Doesn't work across instances
- **Kafka/event sourcing**: Overkill for this use case
- **Optimistic locking only**: Race condition window