# Medical Connect Ethiopia

A modern, full-stack healthcare appointment booking platform connecting patients with healthcare providers across Ethiopia.

## 🏥 Overview

Medical Connect Ethiopia is a comprehensive digital health platform that enables patients to discover healthcare facilities, book appointments with qualified doctors, manage their medical visits, and provide feedback through reviews and complaints. Built with modern technologies and following best practices for healthcare applications.

## ✨ Features

### For Patients
- 🔐 **Secure Authentication** - Phone/email registration with JWT tokens
- 🏥 **Facility Discovery** - Search hospitals, clinics, and health centers by location, specialty, and type
- 👨‍⚕️ **Doctor Directory** - Browse verified doctors with specialties, ratings, and availability
- 📅 **Appointment Booking** - Real-time slot availability with concurrency control
- 📋 **Appointment Management** - View, reschedule, or cancel appointments
- ⭐ **Reviews & Ratings** - Rate doctors and facilities (48-hour editable window)
- 📝 **Complaints** - File and track complaints
- 🔔 **Notifications** - In-app and push notifications for appointment updates
- 👤 **Profile Management** - Update personal information and preferences

### For Doctors
- 📊 **Dashboard** - Overview of appointments, reviews, and stats
- 📅 **Availability Management** - Set working hours and time-off
- ✅ **Appointment Actions** - Confirm, reject, complete, or mark no-shows
- 👤 **Profile Management** - Update professional information

### For Facility Administrators
- 🏢 **Facility Management** - Update facility details, departments, and hours
- 👨‍⚕️ **Doctor Management** - Manage affiliated doctors
- 📈 **Analytics** - Appointment stats, reviews, and performance metrics
- 📋 **Appointment Oversight** - View and manage all facility appointments

### For System Administrators
- ✅ **Verification Workflows** - Approve/reject facilities and doctors
- 👥 **User Management** - Manage all platform users
- 📊 **Audit Logs** - Comprehensive activity tracking
- ⚙️ **System Configuration** - Reference data and platform settings

## 🛠 Tech Stack

### Backend
| Technology | Version | Purpose |
|------------|---------|---------|
| Node.js | 20 LTS | Runtime |
| Express | 5.x | Web framework |
| PostgreSQL | 16 | Primary database |
| Redis | 7 | Caching & rate limiting |
| Knex.js | 3.x | Query builder & migrations |
| JWT | - | Authentication |
| Jest | 29.x | Testing |

### Mobile (Flutter)
| Technology | Version | Purpose |
|------------|---------|---------|
| Flutter | 3.24+ | UI framework |
| Dart | 3.5+ | Language |
| GetX | 4.6+ | State management & DI |
| Dio | 5.4+ | HTTP client |
| Flutter Secure Storage | 9.0+ | Secure token storage |

### Infrastructure
| Technology | Purpose |
|------------|---------|
| Docker | Containerization |
| Docker Compose | Local development |
| GitHub Actions | CI/CD |
| Nginx | Reverse proxy (production) |

## 📁 Project Structure

```
medical-connect-ethiopia/
├── backend/                 # Node.js/Express API
│   ├── src/
│   │   ├── config/         # Configuration
│   │   ├── middleware/     # Express middleware
│   │   ├── modules/        # Feature modules
│   │   │   ├── auth/
│   │   │   ├── facilities/
│   │   │   ├── doctors/
│   │   │   ├── appointments/
│   │   │   ├── reviews/
│   │   │   ├── complaints/
│   │   │   ├── notifications/
│   │   │   ├── admin/
│   │   │   ├── facilityAdmin/
│   │   │   └── doctor/
│   │   ├── routes/         # Route definitions
│   │   ├── shared/         # Shared utilities
│   │   └── server.js       # Entry point
│   ├── migrations/         # Database migrations
│   ├── seeds/              # Seed data
│   ├── tests/              # Test suites
│   ├── package.json
│   ├── knexfile.js
│   └── Dockerfile
├── mobile/                  # Flutter mobile app
│   ├── lib/
│   │   ├── app/           # App configuration
│   │   ├── core/          # Shared utilities
│   │   ├── data/          # Data layer
│   │   └── modules/       # Feature modules
│   ├── test/              # Tests
│   └── pubspec.yaml
├── docs/                   # Documentation
│   ├── openapi.yaml       # API specification
│   ├── architecture.md    # System architecture
│   ├── traceability.md    # Requirements traceability
│   └── adr/               # Architecture Decision Records
├── .github/workflows/     # CI/CD pipelines
├── docker-compose.yml     # Local development
└── README.md
```

## 🚀 Quick Start

### Prerequisites
- Docker & Docker Compose
- Node.js 20+ (for local backend development)
- Flutter 3.24+ (for mobile development)
- PostgreSQL 16+ (if not using Docker)

### Using Docker (Recommended)

```bash
# Clone the repository
git clone https://github.com/your-org/medical-connect-ethiopia.git
cd medical-connect-ethiopia

# Start all services
docker-compose up -d

# Run migrations
docker-compose exec backend npm run migrate

# Seed database (optional)
docker-compose exec backend npm run seed

# Backend API available at http://localhost:5000/api/v1
# Health check: http://localhost:5000/api/v1/health
```

### Local Development (Backend)

```bash
cd backend

# Install dependencies
npm install

# Copy environment file
cp .env.example .env
# Edit .env with your database credentials

# Run migrations
npm run migrate

# Seed database
npm run seed

# Start development server
npm run dev

# Run tests
npm test
```

### Local Development (Mobile)

```bash
cd mobile

# Install dependencies
flutter pub get

# Run on connected device/emulator
# (Android emulator cannot reach host localhost — point at the host alias:)
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:5000/api/v1
# Linux desktop builds additionally need: sudo apt install libsecret-1-dev

# Run tests
flutter test

# Build for release
flutter build apk --release
flutter build ios --release
```

## 🔧 Configuration

### Backend Environment Variables

```env
# Server
NODE_ENV=development
PORT=5000

# Database
DATABASE_URL=postgresql://user:pass@localhost:5432/medical_connect_ethiopia
# Or individual params:
DB_HOST=localhost
DB_PORT=5432
DB_NAME=medical_connect_ethiopia
DB_USER=postgres
DB_PASSWORD=postgres

# Redis
REDIS_URL=redis://localhost:6379

# JWT
JWT_ACCESS_SECRET=your-super-secret-access-key-min-32-chars
JWT_REFRESH_SECRET=your-super-secret-refresh-key-min-32-chars
JWT_ACCESS_EXPIRY=15m
JWT_REFRESH_EXPIRY=7d

# CORS
CORS_ORIGINS=http://localhost:3000,http://localhost:8080

# Logging
LOG_LEVEL=debug

# OTP (development)
EXPOSE_OTP_IN_RESPONSE=true
```

### Mobile Configuration

Set API base URL at compile time:
```bash
flutter run --dart-define=API_BASE_URL=https://api.yourdomain.com/api/v1
```

Or create `.env` file (requires flutter_dotenv):
```env
API_BASE_URL=http://10.0.2.2:5000/api/v1
```

## 📚 API Documentation

- **OpenAPI/Swagger**: [docs/openapi.yaml](docs/openapi.yaml)
- **Postman Collection**: Import `docs/openapi.yaml` into Postman
- **Base URL**: `http://localhost:5000/api/v1` (development)

### Key Endpoints

| Category | Endpoints |
|----------|-----------|
| Auth | `/auth/register`, `/auth/login`, `/auth/refresh`, `/auth/me` |
| Facilities | `/facilities`, `/facilities/{id}`, `/facilities/{id}/doctors` |
| Doctors | `/doctors`, `/doctors/{id}`, `/doctors/{id}/availability` |
| Appointments | `/appointments`, `/appointments/slots`, `/appointments/{id}/confirm` |
| Reviews | `/reviews`, `/facilities/{id}/reviews`, `/doctors/{id}/reviews` |
| Complaints | `/complaints` |
| Notifications | `/notifications`, `/notifications/{id}/read` |
| Admin | `/admin/facilities`, `/admin/doctors`, `/admin/audit-logs` |

## 🧪 Testing

### Backend
```bash
cd backend

# Unit tests
npm run test:unit

# Integration tests
npm run test:integration

# All tests with coverage
npm test -- --coverage

# Concurrency tests
npm run test:concurrency
```

### Mobile
```bash
cd mobile

# Unit & widget tests
flutter test

# Integration tests (requires emulator)
flutter test integration_test/

# Coverage report
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
```

## 🚢 Deployment

### Staging
```bash
# Trigger via GitHub Actions workflow_dispatch
# Or push to develop branch
git push origin develop
```

### Production
```bash
# Create and push version tag
git tag v1.0.0
git push origin v1.0.0
```

### Manual Docker Deployment
```bash
# Build images
docker-compose -f docker-compose.prod.yml build

# Deploy
docker-compose -f docker-compose.prod.yml up -d

# Run migrations
docker-compose -f docker-compose.prod.yml exec backend npm run migrate
```

## 📖 Documentation

- [Architecture Overview](docs/architecture.md)
- [Requirements Traceability](docs/traceability.md)
- [Architecture Decision Records](docs/adr/)
- [API Specification](docs/openapi.yaml)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Code Standards
- Backend: ESLint + Prettier
- Mobile: `flutter analyze` + `dart format`
- Conventional Commits for commit messages
- All PRs require passing CI checks

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Ethiopian Ministry of Health for healthcare standards guidance
- Open source community for the amazing tools and libraries
- Contributors and testers

## 📞 Support

- **Email**: support@medicalconnect.et
- **Issues**: [GitHub Issues](https://github.com/your-org/medical-connect-ethiopia/issues)
- **Documentation**: [Wiki](https://github.com/your-org/medical-connect-ethiopia/wiki)

---

**Built with ❤️ for better healthcare access in Ethiopia**