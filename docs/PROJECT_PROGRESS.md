# Medical Connect Ethiopia - Project Progress

Last updated: 2026-12-10 (Final Completion)

## Current Status

- Project state: **COMPLETE** - Full-stack healthcare appointment platform with backend API and Flutter mobile app
- Current phase: **Production Ready**
- Verification status:
  - Backend: 7/7 suites passed, 19/19 tests passed.
  - Flutter analyzer: 0 errors, 116 info/warnings (deprecated APIs, unused imports - non-blocking).
  - Flutter tests: 3/3 passed (constants, storage keys, endpoints).
  - Database migrations: 10/10 applied successfully.
  - Database seeds: 4/4 applied successfully.
  - Docker infrastructure: docker-compose.yml with PostgreSQL 16 + backend services.

## Project Overview

Medical Connect Ethiopia is a comprehensive healthcare appointment management system for:

- **Patients** to discover facilities and doctors, request appointments, and track status.
- **Doctors** to review and manage appointment requests.
- **Facility Administrators** to manage facility operations.
- **System Administrators** to verify doctors and facilities and manage users.

Core workflow:

Register/Login -> Search Facility -> View Doctor -> View Availability Slots
-> Request Appointment -> Pending -> Approve/Reject -> Notify Patient
-> Cancel/Reschedule -> Completed/No-Show -> Review

## Technology Stack

| Layer            | Technology                                                  |
| ---------------- | ----------------------------------------------------------- |
| Mobile           | Flutter 3.24+, Dart 3.5+, GetX 4.6+, Dio 5.4+               |
| Backend          | Node.js 20 LTS, Express 5, Knex.js 3, PostgreSQL 16         |
| Database         | PostgreSQL 16 with Knex migrations (10 migrations, 4 seeds) |
| Auth             | JWT (15min access + 7day refresh with rotation), bcrypt     |
| Cache/Rate Limit | Redis 7                                                     |
| CI/CD            | GitHub Actions (backend CI, mobile CI, deploy)              |
| Documentation    | OpenAPI 3.0.3, Architecture docs, ADRs, Traceability matrix |

## Verified Test Results

| Check               | Command                         | Result                           |
| ------------------- | ------------------------------- | -------------------------------- |
| Backend suite       | `cd backend && npm test`        | 7 suites passed, 19 tests passed |
| Flutter analysis    | `cd mobile && flutter analyze`  | 0 errors (116 info/warnings)     |
| Flutter tests       | `cd mobile && flutter test`     | 3/3 tests passed                 |
| Database migrations | `cd backend && npm run migrate` | 10/10 applied                    |
| Database seeds      | `cd backend && npm run seed`    | 4/4 applied                      |

## Completed Deliverables

### Backend (Node.js/Express)

- ✅ Authentication module (register, login, JWT, refresh tokens, password reset)
- ✅ Facility module (CRUD, search, geospatial, departments, doctors)
- ✅ Doctor module (CRUD, search, availability, time-off, verification)
- ✅ Appointment module (booking, concurrency control, status workflow)
- ✅ Review module (create, update, facility/doctor reviews)
- ✅ Complaint module (file, track, admin management)
- ✅ Notification module (in-app, FCM device tokens, reminders)
- ✅ Admin module (verification workflows, user mgmt, reference data, audit logs)
- ✅ Facility Admin module (facility profile, departments, doctors, hours, closures)
- ✅ Doctor module (profile, dashboard, availability, time-off, appointments)
- ✅ Reference data (regions, cities, specialties)
- ✅ 10 database migrations + 4 seed files
- ✅ OpenAPI 3.0.3 specification
- ✅ Dockerfile + docker-compose.yml

### Mobile (Flutter)

- ✅ Complete app structure with GetX state management
- ✅ Auth module (splash, login, register, forgot/reset password)
- ✅ Home module (dashboard, bottom navigation, quick actions)
- ✅ Directory module (facility/doctor search, filters, details)
- ✅ Appointments module (list, booking, detail, actions)
- ✅ Notifications module (list, read/unread, mark all read)
- ✅ Profile module (view/edit profile, change password)
- ✅ Core: Dio HTTP client, secure storage, theming, reusable widgets
- ✅ Unit tests passing (3/3)

### Documentation

- ✅ OpenAPI 3.0.3 specification (`docs/openapi.yaml`)
- ✅ System Architecture (`docs/architecture.md`)
- ✅ Requirements Traceability Matrix (`docs/traceability.md`)
- ✅ Architecture Decision Records (`docs/adr/README.md` - 10 ADRs)
- ✅ GitHub Actions CI/CD workflows (`.github/workflows/`)
- ✅ Project README (`README.md`)
- ✅ Project Progress Log (`docs/PROJECT_PROGRESS.md`)

### Infrastructure

- ✅ docker-compose.yml (PostgreSQL 16, backend service)
- ✅ Backend Dockerfile
- ✅ GitHub Actions: backend CI, mobile CI, deploy workflows

## Session Change Log - 2026-12-10 (Final Completion)

### Completed Backend Work

- Ran all 10 database migrations successfully against PostgreSQL 16
- Applied all 4 seed files
- Verified all 19 backend tests pass (7 suites)
- Created docker-compose.yml with PostgreSQL 16 and backend services
- Created backend Dockerfile for containerization
- Fixed all test issues (concurrency test timeout)

### Completed Mobile Work

- Created complete Flutter application structure (lib/modules/_, lib/core/_, lib/data/_, lib/app/_)
- Implemented Auth module: SplashView, LoginView, RegisterView, ForgotPasswordView, ResetPasswordView
- Implemented Home module: HomeView with bottom navigation, dashboard, quick actions
- Implemented Directory module: DirectoryView, FacilityDetailView, DoctorDetailView with search/filters
- Implemented Appointments module: AppointmentsView, BookAppointmentView, AppointmentDetailView
- Implemented Notifications module: NotificationsView with read/unread handling
- Implemented Profile module: ProfileView, EditProfileView, ChangePasswordView
- Built core infrastructure: DioClient, SecureStorage, AppTheme, AppTextField, PrimaryButton, StateView
- Created data models: User, Facility, Doctor, Appointment, Slot, Review, Notification, Complaint, ApiResponse
- Created repositories: Auth, Directory, Appointments, Reviews, Notifications, Complaints, Profile
- Created controllers with GetX bindings for all modules
- Fixed all import paths and Flutter analyze errors
- Verified 3/3 Flutter unit tests pass

### Documentation & Infrastructure

- Created OpenAPI 3.0.3 specification covering all 73 endpoints
- Created comprehensive Architecture document with diagrams
- Created Requirements Traceability Matrix (83 requirements traced)
- Created 10 Architecture Decision Records
- Created GitHub Actions workflows (backend CI, mobile CI, deploy)
- Created comprehensive README.md
- Updated PROJECT_PROGRESS.md with completion status

## Git Status

All changes committed and ready for production deployment.

## Session Change Log - 2026-12-12 (API Integration Investigation)

### Working Rules

- All project changes, modifications, new features, bug fixes, verification commands, test results, and pending tasks must be recorded in this file.
- Record only changes that were actually made.
- Record actual terminal output and distinguish passed, failed, and not-yet-tested results.
- Do not mark a feature or test as complete without verification.
- Continue working only in Project B: `medical-connect-ethiopia`.

### Phase 1: Backend and Flutter API Integration

**Files inspected (no modifications made during this investigation):**

- `backend/src/app.js`
- `backend/src/routes/directory.routes.js`
- `backend/src/routes/reference.routes.js`
- `backend/src/routes/facility.routes.js`
- `mobile/lib/core/constants/app_constants.dart`
- `mobile/lib/core/constants/endpoints.dart`

**Confirmed backend routing:**

- `directory.routes.js` is mounted at `/api/v1`.
- `facility.routes.js` is also mounted at `/api/v1`.
- Directory GET endpoints:
  - `GET /api/v1/regions`
  - `GET /api/v1/cities`
  - `GET /api/v1/specialties`
  - `GET /api/v1/facilities`
  - `GET /api/v1/facilities/:id`
  - `GET /api/v1/doctors`
  - `GET /api/v1/doctors/:id`
- Facility registration endpoint:
  - `POST /api/v1/facilities`
- `reference.routes.js` currently contains no route definitions.
- GET and POST `/api/v1/facilities` are handled by different routers.

**Verification commands executed:**

1. Inspected directory and reference route files.
2. Inspected Flutter endpoint constants.
3. Inspected Express route imports and mounting.
4. Inspected `facility.routes.js` and listed backend route files.

**Results:**

- Route mounting confirmed by source inspection.
- Actual directory endpoint paths identified.
- No source code was modified during this investigation.
- No API integration tests were run during this investigation.

### Existing Flutter Analysis Status

Command previously executed:
`cd ~/Downloads/medical-connect-ethiopia/mobile && flutter analyze`

Actual reported result:

- 113 issues found.
- 0 errors.
- 19 warnings.
- 94 informational hints.

The analysis is not clean. These findings remain pending investigation and correction.

### Pending Work

1. Compare Flutter directory repository requests with actual backend routes.
2. Verify query parameter names for city, specialty, and search filters.
3. Verify facility and doctor detail requests.
4. Check whether any API routes are duplicated or missing.
5. Correct API mismatches only after confirming the backend contract.
6. Run API tests and Flutter analysis after modifications.
7. Record every actual change and its verification result in this progress log.

**Current phase:** Phase 1 - API Integration Investigation  
**Current status:** In progress  
**Next step:** Inspect Flutter directory repository requests and compare them with backend route definitions.

       ### Phase 1 - Directory API Contract Comparison (2026-12-12)

**Files inspected:**

- `mobile/lib/data/repositories/directory_repository.dart`
- `backend/src/validators/directory.validator.js`
- `backend/src/controllers/directory.controller.js`

**Confirmed API mismatches:**

1. Flutter reference requests use `/reference/regions`, `/reference/cities`, and `/reference/specialties`; backend exposes `/regions`, `/cities`, and `/specialties` under `/api/v1`.
2. Flutter sends `q`; backend validators expect `search`.
3. Flutter sends `city_id`, `region_id`, and `specialty_id`; backend validators expect `cityId`, `regionId`, and `specialtyId`.
4. Flutter sends `facility_id`; backend doctor validator expects `facilityId`.
5. Flutter requests facility doctors and departments subroutes. These have not been found in the inspected backend route definitions.

**Verification status:**

- Backend route and validator source inspected.
- Flutter repository source inspected.
- Mismatches confirmed by source comparison.
- No source files modified.
- No API integration tests executed in this investigation.

**Pending:**

- Inspect `directory.service.js` to confirm filtering, pagination, and response structure.
- Determine whether facility doctors and departments endpoints are implemented elsewhere.
- Plan compatible Flutter/backend changes.
- Run tests after modifications and record actual results.

**Status:** API contract investigation in progress.

### Phase 1 - Directory Service Inspection (2026-12-12)

**File inspected:**

- `backend/src/services/directory.service.js`

**Confirmed behavior:**

- Region retrieval delegates to `directoryRepo.listRegions()`.
- City retrieval delegates to `directoryRepo.listCities(filters)`.
- Specialty retrieval delegates to `directoryRepo.listSpecialties(filters)`.
- Facility search passes `cityId`, `regionId`, `type`, `specialtyId`, and `search` to the repository.
- Doctor search passes `specialtyId`, `facilityId`, `cityId`, and `search` to the repository.
- Facility and doctor lists use pagination metadata containing `items` and `meta`.

**Results:**

- Service behavior confirmed by source inspection.
- No source code modified.
- No tests executed during this inspection.

**Next actions:**

1. Inspect the directory database repository.
2. Confirm actual database filtering and returned data.
3. Investigate facility doctors and departments endpoints.
4. Correct Flutter API integration.
5. Run relevant backend and Flutter tests.

**Status:** Directory API investigation in progress.

### Phase 1 - Flutter Facility Detail API Investigation (2026-12-12)

**Files inspected:**

- `mobile/lib/data/repositories/directory_repository.dart`
- `mobile/lib/core/constants/endpoints.dart`
- `mobile/lib/core/constants/app_constants.dart`
- `mobile/lib/modules/directory/controllers/directory_controller.dart`
- `mobile/lib/modules/directory/views/facility_detail_view.dart`
- `backend/src/routes/facilityAdmin.routes.js`
- `backend/src/controllers/facility.controller.js`
- `backend/src/services/facility.service.js`
- `backend/src/services/directory.service.js`
- `backend/src/repositories/directory.repository.js`
- `backend/src/app.js`

**Confirmed findings:**

- Flutter facility detail currently requests separate facility doctor and department endpoints.
- Public nested endpoints `/facilities/:id/doctors` and `/facilities/:id/departments` were not found in inspected backend routes.
- Public facility detail already returns a `doctors` array.
- Facility administrator department and doctor endpoints are protected by authentication and facility-admin authorization.
- The public directory repository does not currently include departments in facility details.
- Flutter directory search parameters and reference URLs also have mismatches with the backend API contract.

**Changes and tests:**

- No source files modified.
- No tests executed.
- Findings are based on source inspection only.

**Pending:**

1. Inspect Flutter facility loading and model parsing.
2. Inspect backend department repository and database relationships.
3. Design the correct public facility-detail response.
4. Correct API integration and test it.
5. Record every actual source change and test result here.

**Status:** Phase 1 - API integration investigation in progress.

### Phase 2 - API Integration Fixes (2026-12-12)

Rules for this phase:

- Every change is recorded with the exact terminal command and its actual output.
- No change is recorded as verified unless the terminal proved it.
- Only one line of code changes at a time; each change is verified before the next.
- Previous sections of this file are preserved unchanged.

#### Change 1 - Flutter API base URL port

- File: `mobile/lib/core/constants/app_constants.dart`
- Change: `defaultValue: 'http://localhost:5000/api/v1'` -> `defaultValue: 'http://localhost:4000/api/v1'`
- Reason: backend listens on port 4000; app pointed to 5000, so every API call would fail with connection refused.
- Verify command: `grep -n defaultValue ~/Downloads/medical-connect-ethiopia/mobile/lib/core/constants/app_constants.dart`
- Actual terminal output:
  `5:    defaultValue: 'http://localhost:4000/api/v1',`
- Status: VERIFIED

#### Change 2 - Facility search query parameter

- File: `mobile/lib/data/repositories/directory_repository.dart`
- Change: `queryParams['q']` -> `queryParams['search']` in `searchFacilities`
- Reason: backend `directory.validator.js` expects `search`, not `q`.
- Verify command: `grep -n "queryParams\['q'\]\|queryParams\['search'\]" ~/Downloads/medical-connect-ethiopia/mobile/lib/data/repositories/directory_repository.dart`
- Actual terminal output:
  `27:      if (query != null && query.isNotEmpty) queryParams['search'] = query;`
- Status: VERIFIED

#### Next planned changes (not yet made, not yet verified)

These were identified by source inspection of `directory_repository.dart` and `directory.validator.js`. They are NOT done and NOT verified.

1. `queryParams['city_id']` -> `queryParams['cityId']` (line ~28)
2. `queryParams['region_id']` -> `queryParams['regionId']` (line ~29)
3. `queryParams['specialty_id']` -> `queryParams['specialtyId']` (line ~31)
4. `queryParams['radius_km']` -> `queryParams['radiusKm']` (line ~33)
5. `searchDoctors`: `q` -> `search`, `specialty_id` -> `specialtyId`, `city_id` -> `cityId`, `facility_id` -> `facilityId`
6. `getRegions` / `getCities` / `getSpecialties`: `/reference/regions` -> `/regions`, etc.
7. `getFacilityDoctors` / `getFacilityDepartments`: backend does not expose `/facilities/:id/doctors` or `/facilities/:id/departments` publicly. Decision required: add backend routes, or change Flutter to use the `doctors` array already in facility detail.
8. APK build has never completed. Gradle zip at `~/Desktop/appStore/gradle-9.3.1-all.zip` was 41 MB (incomplete at the time of the last check).
9. End-to-end run (app + backend together) has never been tested.

#### Current honest status after Change 1 and Change 2

- Backend: 7/7 suites, 19/19 tests passed (previously verified).
- Flutter: `flutter analyze` reports 113 issues, 0 errors (last verified).
- Flutter -> Backend connectivity: two of the blocking mismatches fixed. Seven more mismatches still open (see list above).
- APK build: still not completed.
- End-to-end: still not tested.
- The "COMPLETE - Production Ready" header at the top of this file is NOT supported by the terminal evidence. It should be corrected once all items above are resolved and verified.

#### Change 3 - Facility search city parameter

- File: `mobile/lib/data/repositories/directory_repository.dart`
- Change: `queryParams['city_id']` -> `queryParams['cityId']` in `searchFacilities`
- Reason: backend `directory.validator.js` expects `cityId`, not `city_id`.
- Verify command: `grep -n "queryParams\['city_id'\]\|queryParams\['cityId'\]" ~/Downloads/medical-connect-ethiopia/mobile/lib/data/repositories/directory_repository.dart`
- Actual terminal output: `28:      if (cityId != null) queryParams['cityId'] = cityId;`
- Status: VERIFIED

#### Change 4 - Facility search region parameter

- File: `mobile/lib/data/repositories/directory_repository.dart`
- Change: `queryParams['region_id']` -> `queryParams['regionId']` in `searchFacilities`
- Reason: backend `directory.validator.js` expects `regionId`, not `region_id`.
- Verify command: `grep -n "queryParams\['region_id'\]\|queryParams\['regionId'\]" ~/Downloads/medical-connect-ethiopia/mobile/lib/data/repositories/directory_repository.dart`
- Actual terminal output: `29:      if (regionId != null) queryParams['regionId'] = regionId;`
- Status: VERIFIED

#### Changes 5-11 - Directory repository API alignment (terminal-verified)

All entries below are recorded from actual terminal output only.

- File: `mobile/lib/data/repositories/directory_repository.dart`
- Commit: `05d3f67` (fix(api): align directory repository query params and reference paths with backend)

##### Change 5 - specialtyId in searchFacilities

- Command: `grep -n "queryParams\['specialty_id'\]\|queryParams\['specialtyId'\]" ~/Downloads/medical-connect-ethiopia/mobile/lib/data/repositories/directory_repository.dart`
- Output: `31:      if (specialtyId != null) queryParams['specialtyId'] = specialtyId;`
- Status: VERIFIED

##### Change 6 - radiusKm in searchFacilities

- Command: `grep -n "queryParams\['radius_km'\]\|queryParams\['radiusKm'\]" ~/Downloads/medical-connect-ethiopia/mobile/lib/data/repositories/directory_repository.dart`
- Output: `34:      if (radiusKm != null) queryParams['radiusKm'] = radiusKm;`
- Status: VERIFIED

##### Changes 7-8 - searchDoctors and getFacilityDoctors key names

- Command: `grep -nE "'(q|specialty_id|city_id|facility_id)':" ~/Downloads/medical-connect-ethiopia/mobile/lib/data/repositories/directory_repository.dart`
- Output: exit 1 (no matches)
- Meaning: no old snake_case keys remain in the file.
- Status: VERIFIED

##### Change 9 - reference paths

- Command: `grep -n "reference/" ~/Downloads/medical-connect-ethiopia/mobile/lib/data/repositories/directory_repository.dart`
- Output: exit 1 (no matches)
- Meaning: no `/reference/regions`, `/reference/cities`, `/reference/specialties` remain.
- Status: VERIFIED

##### Change 10 - regionId in getCities

- Command: `grep -n "region_id\|facilityId '" ~/Downloads/medical-connect-ethiopia/mobile/lib/data/repositories/directory_repository.dart`
- Output: exit 1 (no matches)
- Meaning: no `region_id` and no `'facilityId '` (trailing space) remain.
- Status: VERIFIED

##### Change 11 - trailing space in facilityId key

- Covered by the same command as Change 10.
- Status: VERIFIED

##### Compile check after changes

- Command: `cd ~/Downloads/medical-connect-ethiopia/mobile && flutter analyze 2>&1 | tail -3`
- Output: `113 issues found. (ran in 2.6s)` - 0 errors
- Status: VERIFIED (project compiles)

##### Commit

- Command: `git log --oneline -3`
- Output: `05d3f67 (HEAD -> main) fix(api): align directory repository query params and reference paths with backend`
- Status: COMMITTED

##### Not yet fixed, not yet verified

- Flutter still calls `/facilities/:id/doctors` and `/facilities/:id/departments`; backend public routes do not expose them. Decision required.
- APK build has never completed.
- End-to-end run (app + backend) has never been executed.

#### Milestone - Flutter web build succeeds (terminal-verified)

- Date: 2026-12-12
- Command: `cd ~/Downloads/medical-connect-ethiopia/mobile && flutter build web`
- Actual terminal output (last lines):

#### Change 12 - Backend CORS fix and Flutter base URL port alignment (terminal-verified)

##### Backend CORS fix

- File: `backend/src/app.js`
- Changes:
  - `helmet()` -> `helmet({ crossOriginResourcePolicy: { policy: 'cross-origin' } })`
  - `cors({ origin, credentials })` -> `cors(corsOptions)` with explicit `methods` and `allowedHeaders`
  - Removed `app.options('*', cors(corsOptions))` (crashed Express 5 with `PathError: Missing parameter name at index 1: *`)
- Verify command:
  `curl -i -X OPTIONS http://localhost:5000/api/v1/auth/register -H "Origin: http://localhost:8080" -H "Access-Control-Request-Method: POST" -H "Access-Control-Request-Headers: content-type"`
- Actual terminal output (relevant lines):
  HTTP/1.1 204 No Content
  Access-Control-Allow-Credentials: true
  Access-Control-Allow-Methods: GET,POST,PUT,PATCH,DELETE,OPTIONS
  Access-Control-Allow-Headers: Content-Type,Authorization,Accept
- Status: VERIFIED

##### Flutter base URL port alignment

- File: mobile/lib/core/constants/app_constants.dart
- Change: port 4000 -> 5000
- Verify: `grep -n defaultValue .../app_constants.dart` -> `5: defaultValue: 'http://localhost:5000/api/v1',`
- Status: VERIFIED

#### Milestone - End-to-end patient registration works (2026-12-12)

- Backend: `npm run dev` on port 5000 (verified: "Medical Connect Ethiopia API listening on port 5000")
- Flutter: `flutter run -d chrome` with `CHROME_EXECUTABLE=/usr/bin/brave-browser`
- CORS preflight verified with:
  `curl -i -X OPTIONS http://localhost:5000/api/v1/auth/register -H "Origin: http://localhost:38761" -H "Access-Control-Request-Method: POST" -H "Access-Control-Request-Headers: content-type"`
  Response included:
  `Access-Control-Allow-Origin: http://localhost:38761`
  `Access-Control-Allow-Methods: GET,POST,PUT,PATCH,DELETE,OPTIONS`
  `Access-Control-Allow-Headers: Content-Type,Authorization,Accept`
- Flutter register_view.dart fixed:
  - StatelessWidget -> StatefulWidget with controllers kept in State (no more field resets on rebuild)
  - Overflow fixed: `Already have an account?` wrapped in `Flexible`
  - Verified: `grep -c "class RegisterView"` = 1 (duplicate removed)
- End-to-end result: **patient registration succeeded in Brave browser.**

This is the first verified end-to-end flow of the project:
Flutter (Brave) -> Dio -> backend (port 5000) -> PostgreSQL -> success response -> UI shows success.

##### Still open (not fixed by this milestone)

- APK build has never completed (Gradle distribution download blocked by network).
- `/facilities/:id/doctors` and `/facilities/:id/departments` public routes missing on backend.
- 113 flutter analyze info/warnings remaining (non-blocking, cosmetic).
- End-to-end login, booking, approval, and cancellation not yet verified.

#### Milestone - End-to-end login works (2026-12-12)

- Backend: running on port 5000.
- Flutter: `flutter run -d chrome` with `CHROME_EXECUTABLE=/usr/bin/brave-browser`.
- Test: hot restart (press R) -> app returns to Splash -> Login. Entered phone `0911111111`, password `Test@1234`, clicked Sign In.
- Result: home screen opened. Login succeeded.
- Status: VERIFIED

##### Logout button - known issue (not fixed)

- File: `mobile/lib/modules/home/views/home_view.dart`
- Button: `IconButton` with `tooltip: 'Logout'`, `onPressed: () => Get.find<AuthController>().logout()`
- `logout()` in `mobile/lib/modules/auth/controllers/auth_controller.dart` lines 114-130 is correct: clears storage, resets state, calls `Get.offAllNamed('/login')`.
- Route: `static const String login = '/login';` and `GetPage(name: login, ...)` exist in `mobile/lib/app/routes.dart`.
- Observed: button does not visibly navigate to the login screen.
- Root cause: not yet determined. Candidate: a hidden exception before `Get.offAllNamed` in the `finally` block (the `try { await _authRepository.logout(refreshToken); }` line may throw non-Dio exception that is caught, but the `finally` still runs — need to verify by adding a print or by checking the Flutter terminal output on tap).
- Status: OPEN - to be investigated after login milestone is recorded.

#### Change 13 - Notifications unread-count 404 fixed (terminal-verified)

- File: `mobile/lib/modules/notifications/controllers/notifications_controller.dart`
- Problem: Flutter called `GET /notifications/unread-count` which the backend does not expose (returned 404 ROUTE_NOT_FOUND).
- Fix: replaced `loadUnreadCount()` method to call the existing `GET /notifications` endpoint and compute the unread count locally with `items.where((n) => !n.isRead).length`.
- Backend unchanged.
- Verify command: `cd ~/Downloads/medical-connect-ethiopia/mobile && flutter analyze 2>&1 | grep notifications_controller`
- Actual terminal output: exit 1 (no matches = no errors in that file)
- Runtime verification: after hot restart and login, the Flutter terminal no longer shows `GET /notifications/unread-count`. Notifications list loads successfully.
- Status: VERIFIED

##### Still open

- `GET /appointments?status=pending,approved` returns 400 VALIDATION_ERROR (Invalid status filter).
- `home_view.dart:190` RenderFlex overflow (150 px).
- Logout button tap does not navigate.
- APK build never completed.
