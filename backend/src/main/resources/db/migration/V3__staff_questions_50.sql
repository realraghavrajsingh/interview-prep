-- ============================================================
-- 50 Staff-Level Java / System Design Questions
-- ============================================================

-- Java Core - Advanced Staff Questions
INSERT INTO questions (title, content, category_id, difficulty, target_role, tags) VALUES
('Design a custom lock-free concurrent data structure for a real-time analytics pipeline',
 'You need a concurrent ring buffer that supports multiple producers and a single consumer with zero allocation in the hot path. Explain how to implement it using sun.misc.Unsafe or VarHandle, memory fencing, padding to avoid false sharing, and how to benchmark it against Disruptor. What are the JMM implications?',
 1, 'EXPERT', 'STAFF', '["lock-free", "concurrency", "VarHandle", "false-sharing", "Disruptor"]'),

('How would you design a Java agent for production runtime instrumentation?',
 'Your company needs to add distributed tracing to 200+ services without code changes. Design a Java agent using java.lang.instrument and ByteBuddy/ASM that intercepts HTTP calls, JDBC queries, and Kafka producers. Cover: class loading pitfalls, performance overhead measurement, safe retransformation, and canary rollout strategy.',
 1, 'EXPERT', 'STAFF', '["java-agent", "bytecode", "instrumentation", "ByteBuddy", "observability"]'),

('Explain Project Panama and how it changes JNI-based native interop',
 'Compare the Foreign Function & Memory API (Project Panama) with traditional JNI. When would you still use JNI? Design a high-performance integration with a C library (e.g., RocksDB or OpenSSL) using Panama. Cover memory lifecycle, thread safety, and benchmarking against JNI.',
 1, 'EXPERT', 'STAFF', '["panama", "FFI", "JNI", "native", "performance"]'),

('Design a GC-tuning strategy for a Java service with strict P99 latency SLOs',
 'Your service must maintain P99 latency under 10ms while processing 50K requests/second. Walk through: choosing between G1/ZGC/Shenandoah, heap sizing methodology, GC log analysis, allocation profiling with JFR, and building automated GC-tuning feedback loops in CI. How do you handle GC regressions in production?',
 1, 'EXPERT', 'STAFF', '["GC-tuning", "ZGC", "Shenandoah", "JFR", "latency-SLO"]'),

('How do you build a compile-time annotation processor for enforcing architectural rules?',
 'Design an annotation processor that enforces domain boundaries at compile time (e.g., service layer cannot import repository layer directly). Cover: javax.annotation.processing API, incremental compilation support, IDE integration, error reporting, and how this compares to ArchUnit runtime checks.',
 1, 'EXPERT', 'STAFF', '["annotation-processor", "architecture", "compile-time", "ArchUnit"]'),

('Analyze and resolve a production ClassLoader leak in a long-running Java application',
 'Your application''s metaspace grows by 50MB/hour and eventually OOMs. Walk through: diagnosing ClassLoader leaks using heap dumps and MAT, common causes (ThreadLocal, JDBC drivers, reflection caches), prevention strategies, and designing a ClassLoader architecture for hot-reloadable plugin systems.',
 1, 'EXPERT', 'STAFF', '["ClassLoader", "metaspace", "memory-leak", "heap-dump", "MAT"]'),

('Design a high-throughput serialization framework for inter-service communication',
 'Compare Protocol Buffers, FlatBuffers, Cap''n Proto, MessagePack, and Kryo for a trading system sending 1M messages/second. Cover: schema evolution guarantees, zero-copy deserialization, backward compatibility, code generation vs reflection, and benchmarking methodology.',
 1, 'EXPERT', 'STAFF', '["serialization", "protobuf", "FlatBuffers", "zero-copy", "performance"]'),

-- Spring Boot - Staff-Level Questions
('Design a Spring Boot platform SDK used by 200+ microservices in your organization',
 'You''re building the core Spring Boot starter that all services must use. It must provide: standardized logging, metrics, tracing, health checks, security, and database configuration. Cover: starter design principles, backward compatibility across versions, optional auto-configuration, BOM management, and migration tooling.',
 2, 'EXPERT', 'STAFF', '["platform-SDK", "starter", "BOM", "standardization", "cross-cutting"]'),

('Implement a distributed configuration system with Spring Cloud Config and runtime refresh',
 'Design configuration management for 200 microservices requiring runtime config changes without restarts. Compare Spring Cloud Config Server vs Consul vs Vault. Cover: encrypted secrets, config versioning, selective refresh via Spring Cloud Bus, canary config rollout, and blast radius management.',
 2, 'EXPERT', 'STAFF', '["config-management", "spring-cloud", "Consul", "Vault", "runtime-refresh"]'),

('How would you implement request-scoped multi-tenancy in a Spring Boot SaaS application?',
 'Design multi-tenancy at the database level for a SaaS platform. Compare: shared database with discriminator column, schema-per-tenant, and database-per-tenant. Implement tenant resolution, dynamic DataSource routing, Hibernate filters, and migration strategies. How do you prevent cross-tenant data leaks?',
 2, 'EXPERT', 'STAFF', '["multi-tenancy", "SaaS", "DataSource-routing", "Hibernate", "security"]'),

('Design Spring Boot health checks and readiness probes for a Kubernetes deployment',
 'Your services have complex dependencies (database, Kafka, Redis, external APIs). Design a health check strategy that prevents cascading failures. Cover: liveness vs readiness semantics, custom health indicators with circuit breakers, graceful startup/shutdown ordering, and preventing thundering herd on dependency recovery.',
 2, 'HARD', 'STAFF', '["health-checks", "Kubernetes", "readiness", "graceful-shutdown"]'),

('Build a framework for zero-downtime database migrations in Spring Boot',
 'Design a process for safe schema migrations in a continuously deployed environment. Cover: expand-and-contract pattern, Flyway vs Liquibase for team workflows, backward-compatible migrations, large table migrations without locking, online schema change tools (gh-ost, pt-osc), and rollback strategies.',
 2, 'EXPERT', 'STAFF', '["database-migration", "zero-downtime", "Flyway", "expand-contract"]'),

-- Microservices - Staff Architecture Questions
('Design an event-driven architecture for a financial services platform processing $1B daily',
 'Architect an event-driven system for a payment platform handling millions of transactions. Cover: event schema design (CloudEvents), event versioning and compatibility, exactly-once processing guarantees, dead letter queues, event replay and reprocessing, regulatory audit trails, and disaster recovery.',
 3, 'EXPERT', 'STAFF', '["event-driven", "payments", "CloudEvents", "audit", "exactly-once"]'),

('How do you implement distributed tracing across 100+ heterogeneous microservices?',
 'Some services use Java, others Python and Go. Design an observability platform using OpenTelemetry. Cover: context propagation across async boundaries, trace sampling strategies for high-volume systems, correlating traces with logs and metrics, custom span attributes for business context, and tail-based sampling.',
 3, 'EXPERT', 'STAFF', '["distributed-tracing", "OpenTelemetry", "observability", "sampling"]'),

('Design a service mesh migration strategy for a large Kubernetes-based platform',
 'You''re migrating 150 services from library-based (Resilience4j) to Istio service mesh. Design the migration plan covering: sidecar injection strategy, mTLS rollout phases, traffic management migration, performance benchmarking, debugging tools, and rollback procedures. How do you handle stateful services?',
 3, 'EXPERT', 'STAFF', '["service-mesh", "Istio", "migration", "mTLS", "Kubernetes"]'),

('Design a contract testing strategy for a microservices ecosystem',
 'With 80 services and 300+ API contracts, integration testing is a bottleneck. Design a contract testing approach using Pact or Spring Cloud Contract. Cover: consumer-driven contracts, provider verification in CI, contract versioning, breaking change detection, and organizational adoption strategy.',
 3, 'HARD', 'STAFF', '["contract-testing", "Pact", "Spring-Cloud-Contract", "CI/CD"]'),

('Architect a multi-region active-active microservices deployment',
 'Design an active-active deployment across US-East, EU-West, and AP-Southeast. Cover: request routing (latency-based vs geo), data replication strategy per service, conflict resolution, regional failover automation, compliance with data residency laws (GDPR), and cost optimization.',
 3, 'EXPERT', 'STAFF', '["multi-region", "active-active", "GDPR", "failover", "geo-routing"]'),

('Design a platform for managing 500+ microservices: developer portal, service catalog, and governance',
 'Build an internal developer platform covering: service registration and discovery, API documentation aggregation, dependency graph visualization, ownership tracking, SLO dashboards, security policy enforcement, and golden path templates. Compare Backstage vs custom solution.',
 3, 'EXPERT', 'STAFF', '["developer-platform", "Backstage", "service-catalog", "governance"]'),

-- Distributed Systems - Staff-Level Questions
('Design a distributed lock service with fencing tokens for a payment system',
 'Implement a distributed lock that prevents split-brain issues. Explain why Redlock is controversial (Martin Kleppmann''s analysis). Design a fencing token mechanism using monotonic sequences. Cover: lock expiration strategy, clock skew handling, and comparison with ZooKeeper/etcd-based locking.',
 4, 'EXPERT', 'STAFF', '["distributed-lock", "Redlock", "fencing-tokens", "consensus"]'),

('Design a conflict-free replicated data type (CRDT) for a collaborative editing system',
 'Build a real-time collaborative editor (like Google Docs) using CRDTs. Compare: G-Counter, PN-Counter, LWW-Register, OR-Set, and RGA for text. Explain the mathematical properties (commutativity, associativity, idempotency). How do you handle: garbage collection of tombstones, undo operations, and presence awareness?',
 4, 'EXPERT', 'STAFF', '["CRDT", "collaborative-editing", "eventual-consistency", "conflict-resolution"]'),

('How do you design a system that provides exactly-once semantics across distributed services?',
 'True exactly-once is impossible in distributed systems. Explain why, and design a practical system that achieves effectively-once semantics. Cover: idempotency keys, outbox pattern, deduplication windows, Kafka transactional producers/consumers, and the two-generals problem. Where are the boundaries of your guarantee?',
 4, 'EXPERT', 'STAFF', '["exactly-once", "idempotency", "outbox-pattern", "two-generals"]'),

('Design a distributed rate limiter that handles 1M+ requests/second across 50 edge nodes',
 'Build a rate limiter for a global CDN. Compare: local-only, synchronized, and probabilistic approaches. Design a gossip-based protocol for sharing rate state. Cover: token bucket with distributed state, sliding window with Redis Cluster, handling node failures, and allowing controlled burst capacity.',
 4, 'EXPERT', 'STAFF', '["rate-limiter", "distributed", "gossip-protocol", "edge-computing"]'),

('Explain the Raft consensus algorithm in enough detail to implement it',
 'Walk through Raft: leader election (RequestVote RPC), log replication (AppendEntries RPC), safety (election restriction, commit rules), and membership changes (joint consensus). How does it handle: network partitions, slow followers, log compaction (snapshotting), and pre-vote extension? Compare with Multi-Paxos.',
 4, 'EXPERT', 'STAFF', '["Raft", "consensus", "leader-election", "log-replication", "Paxos"]'),

('Design a distributed transaction coordinator supporting both ACID and BASE semantics',
 'Build a system that lets services choose between strong consistency (2PC) and eventual consistency (Saga) per transaction type. Cover: two-phase commit protocol limitations, Saga compensation design, hybrid approaches, transaction timeout handling, and how Google Spanner achieves external consistency.',
 4, 'EXPERT', 'STAFF', '["2PC", "Saga", "Spanner", "external-consistency", "distributed-transactions"]'),

('Architect a chaos engineering platform for validating distributed system resilience',
 'Design a chaos engineering system for a 200-service platform. Cover: steady-state hypothesis definition, fault injection types (network, disk, process, clock skew), blast radius control, automated experiment scheduling, GameDay processes, and integration with CI/CD for continuous resilience validation.',
 4, 'EXPERT', 'STAFF', '["chaos-engineering", "resilience", "fault-injection", "GameDay"]'),

-- Kafka - Staff-Level Questions
('Design a Kafka-based change data capture (CDC) pipeline for database synchronization',
 'Build a CDC system using Debezium + Kafka Connect to synchronize data from PostgreSQL to Elasticsearch, Redis, and a data lake. Cover: connector configuration, schema evolution with Schema Registry (Avro), exactly-once delivery to sinks, handling schema changes in source database, and monitoring pipeline health.',
 5, 'EXPERT', 'STAFF', '["CDC", "Debezium", "Kafka-Connect", "Schema-Registry"]'),

('Design a Kafka Streams application for real-time fraud detection',
 'Build a streaming fraud detection system that processes 100K transactions/second with sub-second latency. Cover: KStream vs KTable vs GlobalKTable, windowed aggregations, stateful processing with RocksDB state stores, interactive queries, exactly-once processing, and handling late-arriving events.',
 5, 'EXPERT', 'STAFF', '["Kafka-Streams", "fraud-detection", "stateful-processing", "RocksDB"]'),

('How do you operate Kafka at scale: 500 brokers, 50K topics, 10TB/hour throughput?',
 'Design the operational framework for a large Kafka deployment. Cover: cluster sizing and hardware selection, topic/partition governance, broker rack-awareness, ISR tuning, quota management per tenant, monitoring (Burrow, Cruise Control), capacity planning, and zero-downtime version upgrades.',
 5, 'EXPERT', 'STAFF', '["Kafka-operations", "scaling", "Cruise-Control", "capacity-planning"]'),

('Design a dead letter queue (DLQ) strategy with automated retry and alerting for Kafka consumers',
 'Build a production-grade DLQ system. Cover: retry topic hierarchy (retry-1, retry-2, retry-3, DLQ), exponential backoff without blocking main consumer, poison pill detection, automated retry with circuit breaker, DLQ consumer dashboard, and reconciliation processes for business-critical messages.',
 5, 'EXPERT', 'STAFF', '["DLQ", "retry", "error-handling", "poison-pill", "reconciliation"]'),

('Implement Kafka MirrorMaker 2 for multi-datacenter replication with failover',
 'Design cross-datacenter Kafka replication for disaster recovery. Cover: MirrorMaker 2 architecture, topic renaming and offset translation, active-passive vs active-active topologies, consumer failover without message loss, RPO/RTO guarantees, and testing failover procedures.',
 5, 'EXPERT', 'STAFF', '["MirrorMaker", "multi-DC", "replication", "disaster-recovery"]'),

-- Database - Staff-Level Questions
('Design a time-series database architecture for IoT sensor data at petabyte scale',
 'Build a system ingesting 10M sensor readings/second with 1-year hot retention and 5-year cold storage. Compare: TimescaleDB, InfluxDB, QuestDB, and ClickHouse. Cover: data model design, partitioning by time, compression strategies, downsampling policies, and query patterns for dashboards vs analytics.',
 6, 'EXPERT', 'STAFF', '["time-series", "IoT", "TimescaleDB", "ClickHouse", "petabyte"]'),

('How do you perform online schema migrations on a 5TB PostgreSQL database with zero downtime?',
 'Your users table has 2 billion rows and you need to add a NOT NULL column with a default. Walk through: pg_repack vs gh-ost, CREATE INDEX CONCURRENTLY, backfill strategies using batched updates, logical replication for major version upgrades, and monitoring migration impact on production traffic.',
 6, 'EXPERT', 'STAFF', '["schema-migration", "PostgreSQL", "zero-downtime", "pg_repack"]'),

('Design a database access layer that transparently handles read replicas and write routing',
 'Build a Spring Data abstraction that routes reads to replicas and writes to the primary. Cover: AbstractRoutingDataSource, transaction-aware routing, handling replication lag for read-after-write consistency, connection pooling per datasource, and automatic failover when primary goes down.',
 6, 'HARD', 'STAFF', '["read-replicas", "routing", "replication-lag", "Spring-Data"]'),

('Design a multi-model database strategy for an e-commerce platform',
 'Your platform needs: relational data (orders), document store (product catalog), graph database (recommendations), search engine (product search), and cache (sessions). Design the polyglot persistence architecture. Cover: data synchronization patterns, transaction boundaries, operational complexity management, and when to consolidate.',
 6, 'EXPERT', 'STAFF', '["polyglot-persistence", "multi-model", "data-sync", "e-commerce"]'),

('Implement a distributed query engine that federates across PostgreSQL, MongoDB, and Elasticsearch',
 'Design a query layer that lets analysts write SQL queries spanning multiple data stores. Cover: query planning and optimization, pushdown predicates, join strategies across stores, caching intermediate results, and comparison with Presto/Trino and Apache Drill.',
 6, 'EXPERT', 'STAFF', '["query-federation", "Presto", "Trino", "polyglot", "SQL"]'),

-- System Design - Staff-Level Questions
('Design a global content delivery network (CDN) from scratch',
 'Build a CDN serving 500K requests/second globally. Cover: PoP architecture, consistent hashing for cache distribution, cache invalidation strategies, origin shielding, TLS termination at edge, DDoS mitigation, real-time analytics, and cost modeling per GB served. How do you handle cache stampede on popular content?',
 7, 'EXPERT', 'STAFF', '["CDN", "caching", "edge-computing", "DDoS", "consistent-hashing"]'),

('Design a real-time multiplayer game backend supporting 10M concurrent players',
 'Architect the backend for a battle royale game. Cover: game state synchronization (authoritative server model), matchmaking system, network protocol (UDP with reliability layer), spatial partitioning for world state, lag compensation, anti-cheat mechanisms, and horizontal scaling of game servers.',
 7, 'EXPERT', 'STAFF', '["game-backend", "real-time", "UDP", "matchmaking", "anti-cheat"]'),

('Design a machine learning feature store for a recommendation engine',
 'Build a feature store serving 50K feature lookups/second with P99 under 5ms for online inference, plus batch access for model training. Cover: online/offline store architecture, feature computation pipelines, point-in-time correctness, feature versioning, and comparison with Feast/Tecton/Hopsworks.',
 7, 'EXPERT', 'STAFF', '["feature-store", "ML", "recommendation", "low-latency"]'),

('Design a data pipeline platform processing 50TB/day with end-to-end exactly-once guarantees',
 'Build a platform for ETL, stream processing, and analytics. Cover: ingestion (Kafka, Kinesis), processing (Spark, Flink), storage (data lake with Iceberg/Delta), orchestration (Airflow), data quality checks, schema enforcement, and lineage tracking. How do you handle late-arriving data and schema evolution?',
 7, 'EXPERT', 'STAFF', '["data-pipeline", "Flink", "Iceberg", "data-quality", "lineage"]'),

('Design a secrets management system for a zero-trust infrastructure',
 'Build a secrets platform for 500 services handling database credentials, API keys, certificates, and encryption keys. Cover: secret rotation automation, short-lived credentials, dynamic secrets with Vault, mutual TLS certificate issuance, audit logging, break-glass procedures, and compliance (SOC2, PCI-DSS).',
 7, 'EXPERT', 'STAFF', '["secrets-management", "Vault", "zero-trust", "mTLS", "compliance"]'),

('Design a multi-tenant SaaS platform billing system handling usage-based pricing',
 'Build a billing system for a cloud platform with per-API-call, per-GB, and per-seat pricing tiers. Cover: metering pipeline, usage aggregation (real-time and batch reconciliation), invoice generation, Stripe integration, dunning management, revenue recognition (ASC 606), and abuse prevention.',
 7, 'EXPERT', 'STAFF', '["billing", "metering", "SaaS", "usage-based-pricing", "Stripe"]'),

('Design a document search engine supporting 1 billion documents with sub-100ms query latency',
 'Build a search system from index construction through query serving. Cover: inverted index design, BM25 vs vector search (hybrid), index partitioning (shard-by-document vs shard-by-term), query fan-out and result merging, index updates without downtime, and relevance tuning with learning-to-rank.',
 7, 'EXPERT', 'STAFF', '["search-engine", "inverted-index", "BM25", "vector-search"]'),

('Design an A/B testing platform for a product with 100M monthly active users',
 'Build an experimentation platform. Cover: traffic allocation (consistent hashing on user ID), metric collection pipeline, statistical analysis (frequentist vs Bayesian), sequential testing for early stopping, interaction detection between concurrent experiments, feature flags integration, and guardrail metrics.',
 7, 'EXPERT', 'STAFF', '["A/B-testing", "experimentation", "statistics", "feature-flags"]'),

('Design a real-time collaborative whiteboard application',
 'Build a multiplayer whiteboard (like Figma/Miro). Cover: operational transformation vs CRDT for conflict resolution, WebSocket fan-out architecture, spatial indexing for viewport-based rendering, undo/redo across collaborative edits, offline support with sync, and supporting 1000 concurrent editors on one board.',
 7, 'EXPERT', 'STAFF', '["collaborative", "CRDT", "OT", "WebSocket", "real-time"]'),

-- API Design & Architecture - Staff Questions
('Design an API platform with self-service onboarding for external developers',
 'Build a developer platform supporting 1000 external partners. Cover: API key management, OAuth 2.0 flows, rate limiting tiers, usage analytics dashboard, SDK generation from OpenAPI specs, sandbox environments, webhook management, and API deprecation lifecycle.',
 8, 'EXPERT', 'STAFF', '["API-platform", "developer-experience", "OAuth", "SDK-generation"]'),

('Design a backward-compatible API evolution strategy for a banking platform',
 'Your banking API serves 500 partners with strict SLAs. Design: additive-only change policy, field deprecation with sunset headers, API lifecycle states (alpha/beta/GA/deprecated/sunset), automated backward compatibility validation in CI, and consumer migration tooling.',
 8, 'EXPERT', 'STAFF', '["API-evolution", "backward-compatibility", "banking", "SLA"]'),

('Design an event-driven API using AsyncAPI for a real-time trading platform',
 'Build an event-driven API layer for a trading system. Cover: AsyncAPI specification design, WebSocket vs SSE vs gRPC streaming, message ordering guarantees, backpressure handling, API gateway for event streams, and client SDK generation from AsyncAPI specs.',
 8, 'EXPERT', 'STAFF', '["AsyncAPI", "event-driven", "WebSocket", "streaming", "trading"]'),

-- DevOps / SRE - Staff Questions
('Design an SLO-driven reliability framework for a microservices platform',
 'Build an SRE framework for 200 services. Cover: defining SLIs/SLOs/SLAs, error budget policies, burn rate alerting, SLO dashboards, error budget-driven deployment gates, blameless postmortem processes, and organizational adoption. How do you handle the tension between feature velocity and reliability?',
 9, 'EXPERT', 'STAFF', '["SLO", "SRE", "error-budget", "reliability", "postmortem"]'),

('Design a progressive delivery platform with canary analysis and automated rollback',
 'Build a deployment system using Argo Rollouts or Flagger. Cover: canary metrics collection, automated canary analysis (Kayenta), traffic shifting strategies, progressive delivery with feature flags, rollback automation, and multi-cluster deployment orchestration.',
 9, 'EXPERT', 'STAFF', '["progressive-delivery", "canary", "Argo-Rollouts", "Flagger"]'),

('Design a GitOps-based infrastructure platform for multi-cluster Kubernetes',
 'Architect a GitOps platform managing 20 Kubernetes clusters across 3 cloud providers. Cover: ArgoCD/Flux configuration, cluster bootstrapping, secret management in Git, multi-tenancy with namespaces and network policies, cost optimization, and disaster recovery for cluster state.',
 9, 'EXPERT', 'STAFF', '["GitOps", "ArgoCD", "Kubernetes", "multi-cluster", "IaC"]'),

-- Behavioral / Leadership - Staff Questions
('How do you create and drive a multi-year technical roadmap across multiple teams?',
 'Describe your approach to long-term technical planning. How do you identify strategic technical investments, build business cases, get executive buy-in, break down into quarterly milestones, handle competing priorities, measure progress, and course-correct? Give a specific example of a roadmap you drove.',
 10, 'HARD', 'STAFF', '["roadmap", "strategy", "executive-alignment", "planning"]'),

('Describe how you mentored an engineer from senior to staff level',
 'What does the journey from senior to staff look like? How do you identify potential staff engineers, create growth opportunities, provide feedback on technical leadership skills, coach on influence without authority, and assess readiness? What specific behaviors distinguish senior from staff?',
 10, 'HARD', 'STAFF', '["mentoring", "career-growth", "staff-engineer", "leadership"]'),

('How do you make build-vs-buy decisions for critical infrastructure components?',
 'Walk through your framework for deciding between building custom solutions vs adopting third-party tools. Cover: total cost of ownership analysis, organizational capability assessment, vendor risk evaluation, migration cost estimation, and how you build consensus across engineering and business stakeholders.',
 10, 'HARD', 'STAFF', '["build-vs-buy", "decision-making", "TCO", "vendor-evaluation"]');
