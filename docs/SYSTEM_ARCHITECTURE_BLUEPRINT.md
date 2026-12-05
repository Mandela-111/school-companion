# Universal System Architecture & Engineering Blueprint

> The master technical blueprint for structuring, building, testing, and maintaining production-grade software applications across Client (Flutter) and Server (FastAPI / Node.js) architectures.

---

## 1. Engineering Philosophy & Mindset

### The Modern AI-Assisted Engineering Role
- **Developer Ownership:** The engineer owns **System Design, Architecture, Data Contracts, Security, Performance, Error Resilience, and Automated Testing**.
- **AI Execution:** The AI handles syntax typing, boilerplate, and implementation based on strict developer-designed contracts.

### The 4 Golden Rules of AI Collaboration
1. **Design Architecture & Contracts First:** Write abstract interfaces, model structures, and API specs before generating code.
2. **Define Test Expectations First (TDD):** Specify expectations using the AAA (Arrange-Act-Assert) pattern.
3. **Audit Every Diff Line:** Treat AI output like a Pull Request (PR) from a junior developer; trace and verify execution paths line-by-line.
4. **Own Security & Edge Cases:** Enforce offline resilience, hardware keystore security, and timeout boundaries explicitly.

---

## 2. Client-Side 5-Layer Clean Architecture (Flutter + Riverpod 3)

Dependencies **always flow inward**:
`UI Widgets` ──► `State Providers` ──► `Repositories` ──► `Services` ──► `Models`

```
lib/
├── models/         # Layer 1: Pure Domain Data Models & Sealed Exceptions
├── services/       # Layer 2: Network Clients (Dio), Hardware Storage & Interceptors
├── repositories/   # Layer 3: Abstract Contracts & Offline-First Implementation
├── data/           # Layer 4: Riverpod 3 State Management & Providers
└── ui/             # Layer 5: Screens, Widgets & Declarative Router (AuthGate)
```

### Layer 1: Models & Sealed Exceptions
- Pure Dart data objects with `.fromJson()` and `.toJson()`. No UI or network dependencies.
- Sealed exception hierarchy (`AppException`, `NetworkException`, `ServerException`, `UnauthorizedException`) for typed error handling.

### Layer 2: Services & Interceptors
- Handles raw external I/O (REST API via `Dio`, Hardware storage via `FlutterSecureStorage`).
- **`AuthInterceptor`:** Automatically injects `Authorization: Bearer <token>` into outgoing requests and triggers background logout on HTTP `401 Unauthorized`.
- **`ApiErrorHandler`:** Maps `DioException` and `SocketException` into typed `AppException` instances.

### Layer 3: Repositories & Offline-First Caching
- **Abstract Interface:** Defines the contract (e.g. `abstract class SchoolRepository`).
- **Concrete Implementation:** Coordinates Remote Services (`SchoolService`) and Local Disk Caching (`LocalCacheService`).
- **Offline Pattern:** Check local cache $\rightarrow$ if hit, return cached data instantly; if miss/expired, fetch over `Dio`, persist to local cache, and return.

### Layer 4: State Management (Riverpod 3)
- **`Notifier` / `NotifierProvider`:** For state machines (e.g. `AuthNotifier` managing `AuthStatus`: `initial`, `authenticated`, `unauthenticated`).
- **`FutureProvider.family<T, P>`:** Used when providers require external UI arguments (e.g. `studentId`).
- **Retry Control:** `retry: (retryCount, error) => null` disables Riverpod 3.x automatic retries to render instant error UI on failure.

### Layer 5: UI & Declarative Routing
- **`AuthGate` Router:** Root gatekeeper widget watching `authNotifierProvider` and reading `UserRole` to declaratively switch between `SplashScreen`, `LoginScreen`, `ParentDashboardScreen`, and `TeacherDashboardScreen` without imperative `Navigator.push` calls.
- **`data.when()`:** Handles `data`, `error`, and `loading` states cleanly.
- **Interactive Retries:** `_buildErrorCard` uses `VoidCallback onRetry` to invoke `ref.refresh(provider)` on network failure.

---

## 3. Server-Side 5-Layer Architecture (FastAPI / Node.js)

Dependencies **always flow inward**:
`Routers / Controllers` ──► `Middleware / Security` ──► `Service Logic` ──► `ORM / Data Access` ──► `Database`

```
┌─────────────────────────────────────────────────────────────────────────────┐
│ 1. Transport Layer (Routers & Controllers)                                 │
│ - Defines HTTP REST endpoints (GET, POST, PUT, DELETE) and validates JSON.  │
├─────────────────────────────────────────────────────────────────────────────┤
│ 2. Security Middleware (Guards & Gateways)                                  │
│ - Validates JWT Bearer tokens, CORS headers, and rate-limiting rules.       │
├─────────────────────────────────────────────────────────────────────────────┤
│ 3. Business Logic / Service Layer                                           │
│ - Core app domain rules (GPA calculation, fee processing, stock updates).   │
├─────────────────────────────────────────────────────────────────────────────┤
│ 4. Data Access / ORM Layer (Repositories & Models)                          │
│ - Translates domain calls to SQL queries / ORM methods (SQLAlchemy/Prisma). │
├─────────────────────────────────────────────────────────────────────────────┤
│ 5. Persistence Layer (Databases & Cloud Storage)                            │
│ - Permanent storage vault (PostgreSQL, MongoDB, Redis, AWS S3).             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## 4. End-to-End System Data Lifecycle

```
[ Admin / Teacher ] ──(Web / App POST)──► [ FastAPI Backend ] ──► [ PostgreSQL Database ]
                                                                             │
                                                                             │ (Persisted)
                                                                             ▼
[ Parent / User ] ◄──(Mobile App GET)─── [ FastAPI Backend ] ◄───────────────┘
```

1. **Write Path:** Teachers/Admins submit data via Web/App $\rightarrow$ FastAPI Router $\rightarrow$ Service $\rightarrow$ ORM $\rightarrow$ PostgreSQL.
2. **Read Path:** Parent Mobile App requests data $\rightarrow$ FastAPI checks JWT Guard $\rightarrow$ Queries PostgreSQL $\rightarrow$ Returns JSON $\rightarrow$ Mobile App parses into Dart Model $\rightarrow$ Renders UI.

---

## 5. Security & Hardware Persistence Standards

- **Hardware Vault:** Tokens and roles are stored in hardware-encrypted storage (`flutter_secure_storage` backed by Android KeyStore / iOS Keychain).
- **Environment Isolation:** Secrets and URLs are loaded via `.env` files (`flutter_dotenv`) and build configurations (`--dart-define`).
- **Network Timeouts:** Connection and receive timeouts are pinned (e.g. 4 seconds) to prevent frozen UI states.

---

## 6. Automated Testing & Verification Blueprint

- **Headless Riverpod Unit Testing:** Tests run against headless `ProviderContainer` without mounting UI widgets.
- **Platform Channel Mocking:** Always initialize `TestWidgetsFlutterBinding.ensureInitialized()` and `FlutterSecureStorage.setMockInitialValues({})` before running Dart VM unit tests.
- **AAA Pattern:** Every test strictly follows **Arrange**, **Act**, **Assert**.
- **Verification Commands:**
  - `flutter analyze` (Must pass with 0 warnings/issues)
  - `flutter test` (Must pass all test suites)

---

## 7. Deliverables & Executive Reporting

Every completed project or feature milestone delivers 3 artifacts:
1. **GitHub Repository:** Clean 5-layer architecture code with passing tests.
2. **Video Demo (2-3 Minutes):** Screen recording demonstrating working features, role-based flows, and error handling.
3. **Case Report Document:** Dual-structured write-up:
   - **Executive Version:** Business problem, solution, ROI, and user value.
   - **Technical Version:** Architecture layers, state management, security specs, and API contracts.
