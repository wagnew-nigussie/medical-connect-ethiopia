# Medical Connect Ethiopia - System Architecture

## Overview

Medical Connect Ethiopia is a comprehensive healthcare appointment booking platform designed to connect patients with healthcare providers across Ethiopia. The system follows a modern, scalable microservices-ready architecture with clear separation of concerns.

## High-Level Architecture

```
┌─────────────────────────────────────────────────────────────────────────┐
│                           Client Layer                                   │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐   │
│  │   Flutter   │  │   Web App   │  │  Admin UI   │  │  3rd Party  │   │
│  │  Mobile App │  │  (Future)   │  │  (Future)   │  │  Integrations│  │
│  └──────┬──────┘  └──────┬──────┘  └──────┬──────┘  └──────┬──────┘   │
└─────────┼────────────────┼────────────────┼────────────────┼──────────┘
          │                │                │                │
          └────────────────┴────────┬────────┴────────────────┘
                                    │
                                    ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                        API Gateway / Load Balancer                       │
│                    (Nginx / Cloud Load Balancer)                         │
└─────────────────────────────────┬───────────────────────────────────────┘
                                  │
                                  ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                        Backend Services (Node.js/Express)               │
│  ┌─────────────────────────────────────────────────────────────────┐   │
│  │                      Express Application                         │   │
│  │  ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐  │   │
│  │  │ Auth    │ │Facilities│ │Doctors  │ │Appoint- │ │Reviews  │  │   │
│  │  │ Module  │ │ Module  │ │ Module  │ │ments    │ │ Module  │  │   │
│  │  └─────────┘ └─────────┘ └─────────┘ └─────────┘ └─────────┘  │   │
│  │  ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐  │   │
│  │  │Complaints│ │Notifica-│ │ Admin   │ │Facility │ │ Doctor  │  │   │
│  │  │ Module  │ │tions    │ │ Module  │ │Admin    │ │ Module  │  │   │
│  │  └─────────┘ └─────────┘ └─────────┘ └─────────┘ └─────────┘  │   │
│  └─────────────────────────────────────────────────────────────────┘   │
└─────────────────────────────────┬───────────────────────────────────────┘
                                  │
                                  ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                          Data Layer                                      │
│  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐        │
│  │  PostgreSQL 16  │  │    Redis 7      │  │   File Storage  │        │
│  │  (Primary DB)   │  │  (Cache/Sessions│  │   (S3/MinIO)    │        │
│  │                 │  │   /Rate Limit)  │  │                 │        │
│  └─────────────────┘  └─────────────────┘  └─────────────────┘        │
└─────────────────────────────────────────────────────────────────────────┘
```

## Backend Architecture Details

### Technology Stack
- **Runtime**: Node.js 20+ (LTS)
- **Framework**: Express 5 (latest)
- **Database**: PostgreSQL 16 with Knex.js query builder
- **Cache/Session**: Redis 7
- **Authentication**: JWT (Access + Refresh tokens), bcrypt for passwords
- **Validation**: Custom middleware with express-validator
- **Documentation**: OpenAPI 3.0 (Swagger)
- **Testing**: Jest with Supertest
- **Process Management**: PM2 (production)

### Module Structure
```
backend/src/
├── config/           # Configuration management
│   ├── env.js        # Environment variables validation
│   ├── db.js         # Database connection pool
│   └── redis.js      # Redis client
├── middleware/       # Cross-cutting concerns
│   ├── auth.js       # JWT authentication
│   ├── validation.js # Request validation
│   ├── rateLimit.js  # Rate limiting
│   └── errorHandler.js
├── modules/          # Feature modules (each self-contained)
│   ├── auth/
│   ├── facilities/
│   ├── doctors/
│   ├── appointments/
│   ├── reviews/
│   ├── complaints/
│   ├── notifications/
│   ├── admin/
│   ├── facilityAdmin/
│   └── doctor/
├── shared/           # Shared utilities
│   ├── repositories/ # Base repository patterns
│   ├── services/     # Common services
│   └── utils/        # Helper functions
├── jobs/             # Background jobs (cron)
├── routes/           # Route definitions
└── server.js         # Application entry point
```

### Design Patterns

1. **Repository Pattern**: Data access abstraction
2. **Service Layer**: Business logic encapsulation
3. **Controller Pattern**: Request/response handling
4. **Middleware Chain**: Cross-cutting concerns
5. **Dependency Injection**: Loose coupling via factory functions
6. **Error Boundaries**: Centralized error handling

## Database Design

### Core Entities
- **Users**: Base authentication entity with roles
- **Patients**: Extended user profile for patients
- **Doctors**: Medical professionals with specialties
- **Facilities**: Healthcare institutions (hospitals, clinics, health centers)
- **Appointments**: Booking records with status workflow
- **Availability**: Doctor time slots and time-off
- **Reviews**: Patient feedback with ratings
- **Complaints**: Issue tracking and resolution
- **Notifications**: In-app and push notifications
- **Audit Logs**: Comprehensive activity tracking

### Key Relationships
```
User (1) ──────< (1) Patient
User (1) ──────< (1) Doctor
User (1) ──────< (1) FacilityAdmin
Doctor (1) ────< (M) DoctorFacility > (1) Facility
Doctor (1) ────< (M) Availability
Appointment (M) > (1) Doctor, (1) Patient, (1) Facility
Review (M) ────> (1) Appointment
Complaint (M) > (1) User
Notification (M) > (1) User
```

## Security Architecture

### Authentication Flow
```
1. User registers with phone + password
2. Server hashes password with bcrypt (cost: 12)
3. JWT access token (15min) + refresh token (7 days) issued
4. Access token in Authorization header
5. Refresh token rotated on use (refresh token rotation)
6. Tokens stored in httpOnly cookies + secure storage (mobile)
```

### Authorization Model
- **Role-Based Access Control (RBAC)**: patient, doctor, facility_admin, sysadmin
- **Resource-Based Permissions**: Ownership checks for appointments, reviews
- **Facility Scoping**: Facility admins only access their facility data
- **Rate Limiting**: Per-IP and per-user limits

### Data Protection
- HTTPS enforced in production
- PII encrypted at rest (pgcrypto)
- Passwords never logged
- OTP codes excluded from logs (configurable)
- CORS configured for specific origins

## Mobile Architecture (Flutter)

### State Management
- **GetX**: Reactive state management with dependency injection
- **Bindings**: Lazy-loaded module dependencies
- **Controllers**: Business logic per feature

### Module Structure
```
mobile/lib/
├── app/              # App configuration
├── core/             # Shared utilities
│   ├── constants/    # App constants & endpoints
│   ├── network/      # Dio HTTP client
│   ├── storage/      # Secure storage
│   ├── theme/        # Material 3 theme
│   └── widgets/      # Reusable UI components
├── data/             # Data layer
│   ├── models/       # Domain models
│   ├── repositories/ # API repositories
│   └── services/     # Local services
└── modules/          # Feature modules
    ├── auth/
    ├── home/
    ├── directory/
    ├── appointments/
    ├── notifications/
    └── profile/
```

### Network Layer
- **Dio**: HTTP client with interceptors
- **Token Management**: Automatic refresh on 401
- **Error Handling**: Unified error mapping
- **Logging**: Debug-mode request/response logging
- **Timeouts**: Configurable per-request

## Infrastructure

### Container Orchestration
```yaml
# docker-compose.yml
services:
  postgres:    # PostgreSQL 16
  redis:       # Redis 7
  backend:     # Node.js API
  # nginx:      # Reverse proxy (production)
```

### CI/CD Pipeline
```
GitHub Actions:
  1. Lint & Type Check
  2. Unit Tests (Backend + Mobile)
  3. Integration Tests
  4. Build Docker Images
  5. Deploy to Staging
  6. Smoke Tests
  7. Deploy to Production (manual approval)
```

### Monitoring & Observability
- **Logging**: Structured JSON logs (Pino/Winston)
- **Metrics**: Prometheus endpoints
- **Tracing**: OpenTelemetry ready
- **Health Checks**: `/health` endpoint
- **Alerting**: Error rate, latency, uptime

## Scalability Considerations

### Horizontal Scaling
- Stateless backend services
- Shared Redis for sessions/cache
- Database read replicas for queries
- CDN for static assets

### Performance Optimization
- Database indexes on query patterns
- Redis caching for reference data
- Pagination on all list endpoints
- Connection pooling (pg pool: 20)

### Future Extensibility
- Event-driven architecture ready (RabbitMQ/Kafka)
- Microservice extraction boundaries defined
- Plugin system for notifications
- Webhook support for integrations

## Deployment Environments

| Environment | Purpose | URL |
|-------------|---------|-----|
| Development | Local development | localhost:5000 |
| Staging | QA/Testing | staging.medicalconnect.et |
| Production | Live users | api.medicalconnect.et |

## Disaster Recovery

- **RPO**: 1 hour (PostgreSQL WAL archiving)
- **RTO**: 4 hours (Automated restore scripts)
- **Backups**: Daily full, hourly incremental
- **Multi-AZ**: Database in multiple availability zones