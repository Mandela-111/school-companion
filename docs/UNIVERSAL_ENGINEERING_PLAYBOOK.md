# Universal Software Engineering & AI Agent Playbook

> A framework-agnostic blueprint for designing, architecting, building, testing, and maintaining production-grade software applications and AI agent workflows across Client, Server, and AI systems.

---

## 1. Engineering Philosophy & AI Collaboration

### The Developer's Role
- **Core Responsibility:** The engineer owns **System Design, Architecture, Data Contracts, Security Boundaries, Error Resilience, Performance, and Verification Gates**.
- **AI Execution:** The AI acts as a high-speed execution assistant for code generation, syntax typing, and boilerplate, working strictly within developer-defined specifications.

### The 4 Golden Rules of AI-Assisted Engineering
1. **Design Contracts First:** Write abstract interfaces, domain schemas, and API contracts before generating implementation code.
2. **Define Test Expectations First (TDD):** Specify test criteria using the Arrange-Act-Assert (AAA) pattern before writing code.
3. **Audit Every Diff Line:** Treat AI output as a Pull Request (PR) from a junior developer; trace and verify execution paths line-by-line.
4. **Own Security & Edge Cases:** Enforce offline resilience, hardware keystore security, and timeout boundaries explicitly in code.

---

## 2. Universal Client-Side 5-Layer Clean Architecture

Dependencies **always flow inward**:
`UI Widgets` ──► `State Providers` ──► `Repositories` ──► `Services` ──► `Models`

```
src/
├── models/         # Layer 1: Pure Domain Data Models & Sealed Exceptions
├── services/       # Layer 2: External I/O (REST Clients, Hardware Storage, Interceptors)
├── repositories/   # Layer 3: Abstract Contracts & Offline-First Implementations
├── data/           # Layer 4: State Management & Reactive Providers
└── ui/             # Layer 5: Views, Components & Declarative Routers
```

### Layer 1: Domain Models & Sealed Exceptions
- Pure data objects with explicit serialization (`fromJson` / `toJson`). Zero UI or network dependencies.
- Sealed exception hierarchy (`AppException`, `NetworkException`, `ServerException`, `UnauthorizedException`) for typed error handling.

### Layer 2: Services & Interceptors
- Handles raw external I/O (HTTP network clients, Hardware storage).
- **`AuthInterceptor`:** Automatically injects `Authorization: Bearer <token>` into outgoing requests and executes logouts on HTTP `401 Unauthorized`.
- **`ApiErrorHandler`:** Maps raw network exceptions into typed domain `AppException` instances.

### Layer 3: Repositories & Offline Caching
- **Abstract Interface:** Defines the domain data contract.
- **Concrete Implementation:** Coordinates remote network services and local disk caching.
- **Offline Fallback Pattern:** Check local cache $\rightarrow$ if hit, return cached data instantly; if miss/expired, fetch over HTTP, save to local cache, and return.

### Layer 4: State Management
- **State Notifiers:** For managing discrete state machines (e.g. `AuthStatus`: `initial`, `authenticated`, `unauthenticated`).
- **Family Providers:** Used when state initialization requires external runtime arguments (e.g. `entityId`).
- **Retry Controls:** Disable automatic background retries to render instant error UI on failure.

### Layer 5: UI & Declarative Routing
- **Declarative Router / AuthGate:** Root gatekeeper widget watching auth state and role properties to route screens without manual imperative navigation.
- **Asynchronous UI State:** Explicitly handles `data`, `error`, and `loading` states.
- **Interactive Retries:** Uses `VoidCallback onRetry` handlers to refresh data providers on network failure.

---

## 3. Universal Server-Side 5-Layer Backend Architecture

Dependencies **always flow inward**:
`Routers / Controllers` ──► `Security Middleware` ──► `Service Logic` ──► `ORM / Data Access` ──► `Database`

```
┌─────────────────────────────────────────────────────────────────────────────┐
│ 1. Transport Layer (Routers & Controllers)                                 │
│ - Defines REST / GraphQL endpoints (GET, POST, PUT, DELETE) & payload schemas.│
├─────────────────────────────────────────────────────────────────────────────┤
│ 2. Security & Middleware Layer                                              │
│ - Validates JWT Bearer tokens, CORS policies, rate-limiting, and headers.   │
├─────────────────────────────────────────────────────────────────────────────┤
│ 3. Business Logic / Service Layer                                           │
│ - Core app domain rules (calculations, validations, workflow dispatching).  │
├─────────────────────────────────────────────────────────────────────────────┤
│ 4. Data Access / ORM Layer (Repositories & Models)                          │
│ - Translates domain calls into database queries (SQLAlchemy, Prisma, ORM).  │
├─────────────────────────────────────────────────────────────────────────────┤
│ 5. Persistence Layer (Databases & Cloud Storage)                            │
│ - Permanent storage vault (PostgreSQL, MongoDB, Redis, AWS S3).             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## 4. End-to-End Full-Stack System Data Lifecycle

```
[ Admin / Producer ] ──(Web/App POST)──► [ REST API Server ] ──► [ SQL Database ]
                                                                        │
                                                                        │ (Persisted)
                                                                        ▼
[ Consumer / Client ] ◄──(Mobile/Web GET)─── [ REST API Server ] ◄──────┘
```

1. **Write Path:** Producer submits data via Client $\rightarrow$ API Router $\rightarrow$ Security Middleware $\rightarrow$ Business Service $\rightarrow$ ORM $\rightarrow$ Database.
2. **Read Path:** Consumer requests data $\rightarrow$ API checks JWT Guard $\rightarrow$ Queries Database $\rightarrow$ Returns JSON $\rightarrow$ Client parses model $\rightarrow$ Renders UI.

---

## 5. Security & Hardware Persistence Standards

- **Hardware Vault:** Tokens and user credentials are saved in hardware-encrypted storage (Android KeyStore / iOS Keychain).
- **Environment Isolation:** Configuration keys and base URLs are loaded via `.env` files and build environment variables (`--dart-define`).
- **Network Timeouts:** Connection and receive timeouts are explicitly set (e.g. 4 seconds) to prevent frozen application states.

---

## 6. AI Agent System Engineering (Playbook Integration)

```
Agent System = Model + Tools + State + Control Flow + Guardrails + Evals
```

```
Deterministic work       → Code / Function / Service
Ambiguous reasoning      → LLM / Reasoning Model
Mandatory sequence       → Graph Workflow
Iterative improvement    → Bounded Loop
Irreversible action      → Validation + Confirmation + Audit Log
```

### Four Control Layers Around Reasoning Models
1. **Learn (Context):** Provide only relevant, active context (concise repo map, loaded skills, task state).
2. **Guard (Validation):** Enforce deterministic schemas, type checks, linters, budget limits, and server-side authorization.
3. **Review (Critique):** Run an independent reviewer in a fresh context to evaluate diffs, architecture, and requirements before merging.
4. **Score (Evals):** Benchmark tool selection, argument accuracy, pass rates, latency, and costs against deterministic rubrics.

### Tool Contracts
- Tools must have narrow responsibilities, strict schemas, structured outputs, explicit error handling, timeouts, and idempotency.

### Bounded Loops
Every iterative loop must include:
- `max_iterations`, `max_duration`, `max_cost`.
- Objective, measurable success conditions.
- Tool allowlists and repeated-failure stop conditions.

---

## 7. Evaluation, CI/CD Gates & Observability

### Deterministic Pipeline Gates
```
Format → Lint → Typecheck → Unit Tests → Integration Tests → Security Scan → Policy Check → Evals → Review → Deploy
```

### Observability Tracing
Every run records: `run_id`, `trace_id`, model version, tool requests, latency, token usage, cost, validation results, and stopping reasons. Secrets and PII must never enter logs.

---

## 8. Automated Testing & Verification Standards

- **Headless Unit Testing:** Run logic tests against headless provider containers without mounting UI widgets.
- **Platform Mocking:** Mock platform channels (secure storage, bindings) before Dart VM execution.
- **AAA Pattern:** All test cases follow **Arrange**, **Act**, **Assert**.
- **Deterministic Check Commands:**
  - `flutter analyze` (Must pass with 0 warnings/errors)
  - `flutter test` (Must pass 100% of test suites)
