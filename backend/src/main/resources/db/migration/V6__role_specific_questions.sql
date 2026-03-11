-- ============================================================
-- New Categories for QA, DevOps, and Architect roles
-- ============================================================
INSERT INTO categories (name, description, icon, sort_order) VALUES
('QA & Testing',          'Test strategies, automation frameworks, performance testing, and quality engineering',   'check-circle', 11),
('DevOps & Platform',     'CI/CD pipelines, infrastructure as code, containers, cloud platforms, and GitOps',      'cloud',        12),
('Software Architecture', 'Architectural patterns, design principles, ADRs, and enterprise architecture decisions', 'building',     13);

-- ============================================================
-- QA-Specific Questions (category_id = 11)
-- ============================================================
INSERT INTO questions (title, content, category_id, difficulty, target_role, tags) VALUES
(
    'Design a comprehensive test automation strategy for a microservices platform',
    'You are the QA lead for a platform with 60 microservices. Design a test automation strategy covering:
1. Test pyramid (unit, integration, contract, E2E) — what percentage at each level?
2. Contract testing between services using Pact or Spring Cloud Contract
3. API test automation framework selection (REST Assured, Karate, Playwright for API)
4. Test data management across environments
5. CI/CD integration — when do which tests run?
6. Flaky test detection and quarantine strategies
7. Test coverage metrics and quality gates',
    11, 'HARD', 'QA',
    '["test-automation", "test-pyramid", "contract-testing", "CI-CD", "microservices"]'
),
(
    'How do you implement performance testing for a high-traffic e-commerce platform?',
    'Your e-commerce site must handle 50,000 concurrent users during flash sales. Design a performance testing approach:
1. Tool selection: JMeter vs Gatling vs k6 vs Locust — trade-offs for each
2. Types of tests: load, stress, soak, spike, and capacity testing
3. Realistic user simulation with think times and session modeling
4. Infrastructure monitoring during tests (CPU, memory, DB connections, response times)
5. Performance baselines, SLOs, and regression detection in CI
6. Distributed load generation for realistic geographic distribution
7. Database and cache performance profiling',
    11, 'HARD', 'QA',
    '["performance-testing", "load-testing", "JMeter", "Gatling", "k6", "SLO"]'
),
(
    'Design a shift-left testing strategy: integrating quality earlier in the SDLC',
    'Your team currently finds 60% of bugs in QA and production. Design a shift-left approach:
1. Static analysis and linting in developer IDEs and pre-commit hooks
2. Unit testing standards and TDD adoption strategy
3. Code review checklists for testability
4. BDD with Cucumber/Gherkin for requirements clarity
5. Developer-owned integration tests vs QA-owned E2E tests
6. Quality metrics: defect escape rate, mean time to detect, test coverage trends
7. Cultural change management — getting developers to own quality',
    11, 'MEDIUM', 'QA',
    '["shift-left", "TDD", "BDD", "static-analysis", "quality-engineering"]'
),
(
    'Explain your approach to testing distributed systems for reliability',
    'How do you test a distributed system that involves Kafka, multiple databases, and external APIs?
1. Integration test environment strategy: testcontainers, Docker Compose, ephemeral environments
2. Testing eventual consistency and async workflows
3. Chaos testing: injecting network failures, slow responses, partition scenarios
4. Idempotency testing for message consumers
5. Testing circuit breakers, retries, and fallback behavior
6. End-to-end tracing in test environments
7. Data consistency verification across services after test scenarios',
    11, 'EXPERT', 'QA',
    '["distributed-testing", "chaos-testing", "testcontainers", "eventual-consistency", "reliability"]'
),
(
    'Design a mobile testing strategy covering iOS, Android, and cross-platform apps',
    'You are building a banking app on React Native with platform-specific native modules. Design the testing approach:
1. Unit testing React Native components with Jest and React Native Testing Library
2. Device farm strategy: BrowserStack, AWS Device Farm, or Sauce Labs
3. Visual regression testing with Applitools or Percy
4. Accessibility testing automation (screen readers, contrast, touch targets)
5. Network condition simulation (offline, slow 3G, intermittent connectivity)
6. Security testing: certificate pinning, biometric auth, data at rest encryption
7. Release testing pipeline: alpha → beta → staged rollout → production',
    11, 'HARD', 'QA',
    '["mobile-testing", "React-Native", "device-farm", "visual-regression", "accessibility"]'
),
(
    'How do you build and maintain a regression test suite that scales?',
    'Your regression suite has grown to 3,000 tests taking 4 hours to run. Design a strategy to manage it:
1. Test prioritization: risk-based, change-based, and historical failure-based
2. Parallel execution across multiple machines/containers
3. Test selection: running only tests affected by code changes (test impact analysis)
4. Maintaining test independence and avoiding shared state
5. Test data management: factories, fixtures, and database seeding
6. Reporting and dashboards: trends, flakiness index, pass rate by area
7. Pruning obsolete tests and refactoring test architecture',
    11, 'MEDIUM', 'QA',
    '["regression-testing", "test-selection", "parallel-execution", "test-maintenance"]'
),
(
    'Design an API testing framework from scratch for a REST/GraphQL platform',
    'Build a robust API testing framework for a platform with 200+ REST endpoints and a GraphQL API:
1. Framework architecture: page-object-model equivalent for APIs (service objects)
2. Authentication handling: OAuth2 token management, multi-tenant testing
3. Request/response validation with JSON Schema
4. Data-driven testing with parameterized test cases
5. GraphQL-specific testing: query validation, mutation testing, subscription testing
6. Mock server for external dependencies (WireMock, MockServer)
7. Integration with CI: parallel execution, reporting, and failure analysis',
    11, 'HARD', 'QA',
    '["API-testing", "REST", "GraphQL", "framework-design", "WireMock"]'
),
(
    'Explain security testing practices for a web application',
    'You need to ensure a financial application meets OWASP Top 10 standards:
1. SAST tools integration (SonarQube, Checkmarx, Semgrep) in CI
2. DAST scanning (OWASP ZAP, Burp Suite) against staging environments
3. Dependency vulnerability scanning (Snyk, Dependabot, Trivy)
4. Penetration testing scope, methodology, and frequency
5. Authentication and authorization testing: privilege escalation, IDOR, session management
6. Input validation testing: SQL injection, XSS, CSRF, SSRF
7. Compliance testing automation for SOC 2, PCI-DSS',
    11, 'EXPERT', 'QA',
    '["security-testing", "OWASP", "SAST", "DAST", "penetration-testing", "compliance"]'
);

-- ============================================================
-- DevOps-Specific Questions (category_id = 12)
-- ============================================================
INSERT INTO questions (title, content, category_id, difficulty, target_role, tags) VALUES
(
    'Design a CI/CD pipeline for a monorepo with 30 microservices',
    'Your organization uses a monorepo containing 30 services, shared libraries, and infrastructure code. Design the CI/CD pipeline:
1. Build tool selection: Bazel, Gradle, Nx, or Turborepo — trade-offs
2. Change detection: only build/test/deploy affected services
3. Shared library versioning and dependency management
4. Pipeline stages: lint → test → build → security scan → deploy
5. Artifact management: container registry, versioning strategy
6. Deployment strategies per service: canary, blue-green, rolling
7. Pipeline performance: caching, parallelism, and build time optimization',
    12, 'HARD', 'DEVOPS',
    '["CI-CD", "monorepo", "Bazel", "pipeline", "change-detection"]'
),
(
    'Design infrastructure as code for a multi-account AWS environment',
    'Architect the IaC strategy for a company with dev, staging, and prod across 3 AWS accounts:
1. Terraform vs Pulumi vs CDK — when to use which?
2. Module design: reusable, versioned, and composable modules
3. State management: remote state, locking, workspace vs directory structure
4. Secret management in IaC: Vault integration, SOPS, AWS Secrets Manager
5. Drift detection and remediation
6. Policy as code: OPA/Sentinel/Checkov for compliance guardrails
7. CI/CD for infrastructure: plan → review → apply workflow',
    12, 'HARD', 'DEVOPS',
    '["IaC", "Terraform", "AWS", "multi-account", "policy-as-code"]'
),
(
    'Design a Kubernetes platform for 100 development teams',
    'Build an internal Kubernetes platform serving 100 teams deploying 500+ services:
1. Cluster topology: single large cluster vs multi-cluster strategy
2. Multi-tenancy: namespaces, resource quotas, network policies, RBAC
3. Developer experience: self-service namespace provisioning, Helm chart templates
4. Ingress and service mesh: NGINX Ingress, Istio, or Cilium
5. Observability stack: Prometheus, Grafana, Loki, Tempo
6. Cost management: right-sizing, spot instances, cluster autoscaler
7. Disaster recovery: etcd backup, cluster state restoration',
    12, 'EXPERT', 'DEVOPS',
    '["Kubernetes", "platform-engineering", "multi-tenancy", "RBAC", "service-mesh"]'
),
(
    'How do you implement GitOps for application and infrastructure deployment?',
    'Design a GitOps workflow for a Kubernetes-based platform:
1. ArgoCD vs Flux: architecture, features, and trade-offs
2. Repository structure: app-of-apps pattern, monorepo vs multi-repo
3. Environment promotion: dev → staging → prod with automated gates
4. Secret management in GitOps: Sealed Secrets, External Secrets Operator, Vault
5. Handling config drift and sync failures
6. Multi-cluster management from a single control plane
7. Rollback strategy and emergency break-glass procedures',
    12, 'HARD', 'DEVOPS',
    '["GitOps", "ArgoCD", "Flux", "Kubernetes", "deployment"]'
),
(
    'Design a container security strategy from build to runtime',
    'Implement comprehensive container security for production workloads:
1. Base image selection and hardening: distroless, Alpine, chainguard
2. Image scanning in CI: Trivy, Grype, Snyk Container
3. Image signing and verification: Cosign, Notary
4. Runtime security: Falco, AppArmor, Seccomp profiles
5. Supply chain security: SBOM generation, SLSA compliance
6. Kubernetes admission controllers: OPA Gatekeeper, Kyverno
7. Secrets injection: avoid baking secrets into images',
    12, 'HARD', 'DEVOPS',
    '["container-security", "Trivy", "Falco", "SBOM", "supply-chain"]'
),
(
    'Design a monitoring and alerting strategy that reduces alert fatigue',
    'Your team is overwhelmed with 500+ alerts/day, most of which are noise. Redesign the alerting system:
1. SLO-based alerting: error budget burn rate alerts vs threshold alerts
2. Alert hierarchy: P1 (page) → P2 (ticket) → P3 (dashboard)
3. Symptom-based vs cause-based alerts
4. Alerting tools: Prometheus Alertmanager, PagerDuty, OpsGenie routing
5. Runbooks and automated remediation for common alerts
6. Alert correlation and deduplication
7. On-call practices: rotation, escalation, and blameless postmortems',
    12, 'MEDIUM', 'DEVOPS',
    '["monitoring", "alerting", "SLO", "on-call", "Prometheus"]'
),
(
    'How do you manage database migrations in a continuous deployment environment?',
    'You deploy to production 20 times/day. Design a safe database migration strategy:
1. Expand-and-contract pattern for backward-compatible changes
2. Flyway vs Liquibase: feature comparison and team workflows
3. Large table migrations without locking: gh-ost, pt-online-schema-change
4. Data backfill strategies for new columns
5. Rollback procedures when migrations fail mid-deploy
6. Schema change validation in CI before deployment
7. Blue-green database deployments and zero-downtime cutovers',
    12, 'HARD', 'DEVOPS',
    '["database-migrations", "zero-downtime", "Flyway", "expand-contract", "continuous-deployment"]'
),
(
    'Design a disaster recovery and business continuity plan for cloud infrastructure',
    'Build a DR strategy for a SaaS platform running on AWS with RPO < 5 min and RTO < 30 min:
1. Multi-region architecture: active-passive vs active-active
2. Data replication: RDS cross-region replicas, S3 cross-region replication
3. Infrastructure-as-code for rapid environment recreation
4. Automated failover: Route 53 health checks, Global Accelerator
5. DR testing: regular gamedays and chaos engineering
6. Runbook automation for failover procedures
7. Cost optimization: pilot light vs warm standby vs hot standby',
    12, 'EXPERT', 'DEVOPS',
    '["disaster-recovery", "multi-region", "AWS", "RTO", "RPO", "business-continuity"]'
);

-- ============================================================
-- Architect-Specific Questions (category_id = 13)
-- ============================================================
INSERT INTO questions (title, content, category_id, difficulty, target_role, tags) VALUES
(
    'Design an architecture decision record (ADR) process for a growing engineering org',
    'You are the principal architect at a company with 200 engineers across 20 teams. Establish an ADR process:
1. ADR template design: context, decision, consequences, alternatives considered
2. When is an ADR required? Decision criteria and governance
3. Review process: architecture review board vs async review vs RFC
4. ADR discoverability: where to store, how to search, linking to code
5. Lightweight vs heavyweight ADRs based on impact scope
6. Measuring ADR adoption and effectiveness
7. Handling disagreements and escalation paths',
    13, 'HARD', 'ARCHITECT',
    '["ADR", "architecture-governance", "decision-making", "RFC", "documentation"]'
),
(
    'When and how should you decompose a modular monolith into microservices?',
    'Your team has a well-structured modular monolith serving 10M users. The CEO wants microservices. Provide an architectural assessment:
1. Signs that decomposition is actually needed vs premature optimization
2. Module boundary analysis using coupling/cohesion metrics
3. Data dependency mapping: which modules share data?
4. Strangler fig vs big bang vs modular extraction patterns
5. Service communication: synchronous REST vs async events vs hybrid
6. Data migration strategy: shared database → database per service
7. Organizational readiness: Conway''s Law, team autonomy, DevOps maturity',
    13, 'EXPERT', 'ARCHITECT',
    '["modular-monolith", "microservices", "decomposition", "Conways-Law", "architecture"]'
),
(
    'Design an event-driven architecture with proper event governance',
    'Architect an event-driven system for a financial services platform processing 500K events/second:
1. Event taxonomy: domain events, integration events, notification events
2. Event schema design: CloudEvents spec, versioning strategy
3. Schema registry and compatibility modes (backward, forward, full)
4. Event catalog and discoverability for teams
5. Event ownership and producer/consumer contracts
6. Choreography vs orchestration: when to use each
7. Event store design for audit trails and event replay',
    13, 'EXPERT', 'ARCHITECT',
    '["event-driven", "event-governance", "CloudEvents", "schema-registry", "choreography"]'
),
(
    'How do you evaluate and select a technology stack for a new enterprise platform?',
    'Your company is building a new customer-facing platform. You must recommend the tech stack:
1. Evaluation framework: build vs buy, maturity, community, hiring pool
2. Frontend: SPA (React/Next.js) vs MPA vs micro-frontends
3. Backend: Java/Spring vs Go vs Node.js vs .NET — objective criteria
4. Database: relational vs document vs polyglot persistence
5. Infrastructure: cloud provider selection, serverless vs containers
6. Proof of concept methodology: what to test, success criteria
7. Migration path and avoiding vendor lock-in',
    13, 'HARD', 'ARCHITECT',
    '["tech-stack", "evaluation", "build-vs-buy", "enterprise", "decision-framework"]'
),
(
    'Design a platform architecture supporting multi-tenancy at enterprise scale',
    'Architect a B2B SaaS platform serving 5,000 enterprise tenants with strict data isolation requirements:
1. Tenancy models: shared everything, schema per tenant, database per tenant — trade-offs
2. Tenant context propagation through the entire stack
3. Data isolation guarantees and compliance (SOC 2, HIPAA)
4. Per-tenant customization: feature flags, branding, workflows
5. Performance isolation: noisy neighbor prevention
6. Tenant onboarding and offboarding automation
7. Cross-tenant analytics without compromising isolation',
    13, 'EXPERT', 'ARCHITECT',
    '["multi-tenancy", "SaaS", "data-isolation", "compliance", "enterprise"]'
),
(
    'Design the migration from a legacy monolith to a modern cloud-native architecture',
    'You inherited a 15-year-old Java EE monolith running on WebLogic with an Oracle database. Design the modernization roadmap:
1. Assessment: application portfolio rationalization (retain, retire, re-host, refactor, rewrite)
2. Phase 1: Lift and shift to containers without code changes
3. Phase 2: Strangler fig pattern for incremental service extraction
4. Phase 3: Database migration from Oracle to PostgreSQL/cloud-native
5. Risk mitigation: running old and new in parallel, feature parity validation
6. Team upskilling plan: from Java EE to Spring Boot, from monolith thinking to distributed
7. Success metrics and stakeholder communication',
    13, 'EXPERT', 'ARCHITECT',
    '["legacy-modernization", "cloud-native", "migration", "strangler-fig", "Java-EE"]'
),
(
    'How do you design for cross-cutting concerns in a distributed architecture?',
    'Architect a consistent approach to cross-cutting concerns across 100+ services owned by 15 teams:
1. Authentication and authorization: centralized auth service, token propagation, policy enforcement
2. Observability: distributed tracing, structured logging, metrics — standardized across languages
3. Configuration management: centralized config vs per-service, runtime refresh
4. Service communication resilience: retries, timeouts, circuit breakers, bulkheads
5. API gateway vs service mesh vs shared libraries — when to use which
6. Inner source: building and maintaining shared platform libraries
7. Governance without bottlenecks: paved roads, not gates',
    13, 'HARD', 'ARCHITECT',
    '["cross-cutting-concerns", "platform-architecture", "service-mesh", "governance", "observability"]'
),
(
    'Design a domain-driven design implementation strategy for enterprise software',
    'Apply DDD to a complex insurance domain with claims processing, underwriting, and policy management:
1. Strategic DDD: identifying bounded contexts and context mapping
2. Tactical DDD: aggregates, entities, value objects, domain events
3. Anti-corruption layers between legacy systems and new bounded contexts
4. Ubiquitous language: establishing and enforcing domain terminology
5. Event storming workshop facilitation for domain discovery
6. Mapping bounded contexts to team boundaries (Conway''s Law alignment)
7. Persistence strategies: one database per bounded context, event sourcing where appropriate',
    13, 'EXPERT', 'ARCHITECT',
    '["DDD", "bounded-context", "aggregates", "event-storming", "domain-modeling"]'
);

-- ============================================================
-- Sample Answers for key role-specific questions
-- ============================================================

-- QA: Test automation strategy answer
INSERT INTO answers (question_id, content, author_type) VALUES
((SELECT id FROM questions WHERE title LIKE 'Design a comprehensive test automation strategy%'), '{
    "explanation": "A robust test automation strategy for microservices must balance test coverage, execution speed, and maintenance cost. The test pyramid provides the foundation, but microservices require additional layers for inter-service contract validation.\n\n**Test Pyramid for Microservices:**\n- **Unit Tests (60-70%)**: Fast, isolated, mock external dependencies. Focus on business logic. Target: <5 min per service.\n- **Integration Tests (15-20%)**: Test with real databases (Testcontainers), message brokers, and external service stubs. Target: <10 min per service.\n- **Contract Tests (5-10%)**: Consumer-driven contracts (Pact) verify API compatibility between services WITHOUT running both. Critical for microservices.\n- **E2E Tests (5%)**: Minimal, focused on critical user journeys only. These are slow and flaky — keep them thin.\n\n**CI/CD Integration:**\n- PR builds: unit + contract tests (must pass in <5 min)\n- Merge to main: unit + integration + contract (target <15 min)\n- Pre-deploy: E2E smoke tests on staging\n- Post-deploy: synthetic monitoring / canary tests",
    "codeExample": "// Contract test with Pact (Consumer side)\n@ExtendWith(PactConsumerTestExt.class)\npublic class OrderServiceConsumerTest {\n    @Pact(consumer = \"order-service\", provider = \"inventory-service\")\n    public V4Pact inventoryCheckPact(PactDslWithProvider builder) {\n        return builder\n            .given(\"product SKU-123 has stock\")\n            .uponReceiving(\"a stock check request\")\n            .path(\"/api/inventory/SKU-123\")\n            .method(\"GET\")\n            .willRespondWith()\n            .status(200)\n            .body(newJsonBody(b -> {\n                b.stringType(\"sku\", \"SKU-123\");\n                b.integerType(\"available\", 50);\n            }).build())\n            .toPact(V4Pact.class);\n    }\n\n    @Test\n    @PactTestFor(pactMethod = \"inventoryCheckPact\")\n    void testInventoryCheck(MockServer mockServer) {\n        InventoryClient client = new InventoryClient(mockServer.getUrl());\n        StockResponse response = client.checkStock(\"SKU-123\");\n        assertThat(response.getAvailable()).isGreaterThan(0);\n    }\n}",
    "tradeoffs": "**Contract Testing vs E2E Testing**: Contract tests are 100x faster and more reliable than E2E tests, but they only verify API shape — not end-to-end business logic. You need both, but invest heavily in contracts to minimize E2E.\n\n**Testcontainers vs Shared Test Environments**: Testcontainers gives isolated, reproducible tests but requires Docker and adds startup time. Shared environments are faster but introduce test interference and flakiness.\n\n**Test Data Management**: Factories (like TestDataBuilder pattern) are more maintainable than fixtures but require more setup. Never share test data between test cases — each test should create its own data.",
    "pitfalls": "1. **Too many E2E tests**: They become slow, flaky, and a maintenance burden. Keep E2E to <50 tests covering critical paths.\n2. **Testing implementation details**: Unit tests that mock every dependency and verify method calls are brittle. Test behavior, not implementation.\n3. **Ignoring contract tests**: Without contracts, you discover integration failures only in staging or production.\n4. **Flaky test tolerance**: A 1% flake rate with 3,000 tests means 30 random failures per run. Implement quarantine and auto-detection.\n5. **No test data isolation**: Tests that depend on pre-existing database state are time bombs.",
    "seniorExpectation": "Should understand the test pyramid, can implement unit and integration tests effectively, knows about contract testing concepts. Has experience with CI/CD test integration.",
    "staffExpectation": "N/A — this is QA-focused content.",
    "realWorldScenario": "At a fintech company with 45 microservices, we reduced our test suite from 6 hours to 25 minutes by: 1) Replacing 400 E2E Selenium tests with 80 Pact contract tests + 20 critical E2E tests, 2) Migrating integration tests to Testcontainers for parallelism, 3) Implementing test impact analysis (only running tests affected by changed code). Defect escape rate dropped from 12% to 3%."
}', 'SYSTEM');

-- DevOps: CI/CD pipeline answer
INSERT INTO answers (question_id, content, author_type) VALUES
((SELECT id FROM questions WHERE title LIKE 'Design a CI/CD pipeline for a monorepo%'), '{
    "explanation": "A monorepo CI/CD pipeline must solve two key challenges: **build efficiency** (only build what changed) and **deployment independence** (deploy services independently despite shared code).\n\n**Change Detection Strategy:**\n1. Compute the diff between the PR branch and main\n2. Map changed files to affected services using a dependency graph\n3. Only run build/test/deploy for affected services + their dependents\n\n**Pipeline Stages:**\n1. **Detect changes** → affected services list\n2. **Lint & Format** → parallel across affected services\n3. **Unit Tests** → parallel, fail-fast\n4. **Build Artifacts** → Docker images with service-specific tags\n5. **Security Scan** → Trivy for container images, Snyk for dependencies\n6. **Integration Tests** → Testcontainers-based, parallel\n7. **Deploy to Staging** → Helm/ArgoCD per service\n8. **E2E Smoke Tests** → critical paths only\n9. **Deploy to Production** → canary rollout with automated analysis\n\n**Shared Library Versioning:**\nUse a build tool that understands the dependency graph (Bazel, Nx). When a shared library changes, all consuming services are automatically rebuilt and tested.",
    "codeExample": "# GitHub Actions monorepo pipeline example\nname: CI/CD\non:\n  push:\n    branches: [main]\n  pull_request:\n\njobs:\n  detect-changes:\n    runs-on: ubuntu-latest\n    outputs:\n      services: ${{ steps.changes.outputs.services }}\n    steps:\n      - uses: actions/checkout@v4\n        with: { fetch-depth: 0 }\n      - id: changes\n        run: |\n          CHANGED=$(git diff --name-only origin/main...HEAD)\n          SERVICES=$(python scripts/affected-services.py $CHANGED)\n          echo \"services=$SERVICES\" >> $GITHUB_OUTPUT\n\n  build-test:\n    needs: detect-changes\n    if: needs.detect-changes.outputs.services != ''[]\n    strategy:\n      matrix:\n        service: ${{ fromJson(needs.detect-changes.outputs.services) }}\n    runs-on: ubuntu-latest\n    steps:\n      - uses: actions/checkout@v4\n      - uses: actions/cache@v4\n        with:\n          path: ~/.m2/repository\n          key: ${{ runner.os }}-maven-${{ hashFiles(format(''services/{0}/pom.xml'', matrix.service)) }}\n      - run: cd services/${{ matrix.service }} && mvn verify\n      - run: docker build -t registry/${{ matrix.service }}:${{ github.sha }} services/${{ matrix.service }}",
    "tradeoffs": "**Bazel vs Gradle vs Nx**: Bazel has the best incremental build support and remote caching but steep learning curve. Gradle is familiar to Java teams. Nx is excellent for JS/TS monorepos. Choose based on primary language.\n\n**Monorepo vs Polyrepo CI/CD**: Monorepo gives atomic cross-service changes and simpler dependency management. Polyrepo gives simpler CI (each repo has its own pipeline) but makes cross-service changes painful.\n\n**Build Caching**: Remote build caching (Bazel Remote Cache, Gradle Build Cache) can reduce build times by 50-80%. Worth the infrastructure investment for 10+ services.",
    "pitfalls": "1. **Building everything on every change**: Without change detection, CI becomes unbearably slow and expensive.\n2. **Shared library changes breaking many services**: Use semantic versioning and compatibility tests for shared libs.\n3. **Deployment coupling**: Even in a monorepo, services should be independently deployable. Avoid deploying all services together.\n4. **Insufficient caching**: Docker layer caching, Maven/Gradle dependency caching, and test result caching are all essential.\n5. **Long-running E2E tests blocking deploys**: Move E2E to async post-deploy verification with automated rollback.",
    "seniorExpectation": "N/A — this is DevOps-focused content.",
    "staffExpectation": "N/A — this is DevOps-focused content.",
    "realWorldScenario": "At a SaaS company with 30 services in a Bazel monorepo, we reduced average CI time from 45 minutes to 8 minutes using: 1) Bazel''s query system for change detection, 2) Remote build caching on S3, 3) Parallel test execution across 10 CI runners, 4) Docker image layer caching with buildkit. Deployment throughput went from 3 deploys/day to 25 deploys/day."
}', 'SYSTEM');

-- Architect: ADR process answer
INSERT INTO answers (question_id, content, author_type) VALUES
((SELECT id FROM questions WHERE title LIKE 'Design an architecture decision record%'), '{
    "explanation": "Architecture Decision Records (ADRs) capture the context, rationale, and consequences of significant technical decisions. They are essential for organizational memory — especially as teams grow and people rotate.\n\n**When to Write an ADR:**\n- Choosing a new technology, framework, or vendor\n- Changing a system boundary or communication pattern\n- Establishing a new architectural pattern or standard\n- Any decision that is costly to reverse\n\n**ADR Template (Lightweight):**\n```\n# ADR-NNN: [Decision Title]\n\n## Status\nProposed | Accepted | Deprecated | Superseded by ADR-XXX\n\n## Context\nWhat is the problem or opportunity? What forces are at play?\n\n## Decision\nWhat did we decide to do?\n\n## Consequences\nWhat are the positive, negative, and neutral outcomes?\n\n## Alternatives Considered\nWhat other options were evaluated and why were they rejected?\n```\n\n**Review Process (Scaled):**\n- **Team-scope decisions**: Peer review within the team, async approval\n- **Cross-team decisions**: RFC process with 1-week comment period, architecture council review\n- **Platform-wide decisions**: Architecture review board with representatives from each domain",
    "codeExample": "# Example ADR stored in repo: docs/adr/0015-adopt-kafka-for-async-messaging.md\n\n# ADR-0015: Adopt Apache Kafka for Asynchronous Inter-Service Messaging\n\n## Status\nAccepted (2024-03-15)\n\n## Context\nOur platform has 40 microservices communicating via synchronous REST calls.\nThis creates tight coupling, cascading failures, and performance bottlenecks\nduring peak traffic. We need an asynchronous messaging backbone.\n\n## Decision\nAdopt Apache Kafka (managed via AWS MSK) as our primary async messaging\nplatform. Services will publish domain events to Kafka topics.\n\n## Consequences\n### Positive\n- Decoupled services: producers and consumers evolve independently\n- Natural event sourcing capability for audit trails\n- Handles traffic spikes via consumer lag instead of dropping requests\n\n### Negative\n- Operational complexity: need Kafka expertise on the platform team\n- Eventual consistency: teams must design for async data propagation\n- Schema management overhead: requires Schema Registry discipline\n\n## Alternatives Considered\n- **RabbitMQ**: Better for task queues but weaker at event streaming\n- **AWS SQS/SNS**: Simpler ops but limited replay and no log compaction\n- **Pulsar**: Promising but smaller community and hiring pool",
    "tradeoffs": "**Lightweight vs Heavyweight ADRs**: Lightweight ADRs (1-2 pages) encourage adoption but may lack depth for complex decisions. Heavyweight RFCs (5-10 pages) provide thorough analysis but slow down decision-making. Use lightweight for most decisions, heavyweight for platform-wide changes.\n\n**Architecture Review Board vs Async Review**: ARBs ensure consistency but become bottlenecks. Async RFC reviews scale better but may lack the depth of real-time discussion. Most organizations need both — async for routine decisions, synchronous for contentious ones.\n\n**Storing ADRs in Code Repos vs Wiki**: Code repos keep ADRs close to the code they affect and versioned with git. Wikis are more discoverable across teams. Best practice: store in code repos, index in a searchable catalog.",
    "pitfalls": "1. **Writing ADRs after the fact**: ADRs should be written BEFORE implementation, as part of the design process. Retroactive ADRs lose the alternatives-considered context.\n2. **Not recording rejected alternatives**: Future engineers will propose the same rejected ideas without this context.\n3. **ADRs that never get updated**: When a decision is superseded, update the old ADR status. Link to the new ADR.\n4. **Too many trivial ADRs**: Not every library choice needs an ADR. Focus on decisions that are expensive to reverse.\n5. **No discoverability**: ADRs buried in repos that nobody can find are useless. Build a searchable index.",
    "seniorExpectation": "N/A — this is Architect-focused content.",
    "staffExpectation": "N/A — this is Architect-focused content.",
    "realWorldScenario": "At a 300-person engineering org, we introduced ADRs after a costly incident where a team unknowingly reimplemented (and broke) a pattern that another team had already solved. We started with a simple Markdown template in each repo''s docs/adr/ folder and built a GitHub Action that auto-indexed all ADRs into a searchable Confluence page. Within 6 months, teams had written 120+ ADRs, and our architecture review meetings shortened from 2 hours to 30 minutes because context was pre-documented."
}', 'SYSTEM');
