-- ============================================================
-- Categories
-- ============================================================
INSERT INTO categories (name, description, icon, sort_order) VALUES
('Java Core',           'Core Java language features, concurrency, JVM internals, and performance',           'coffee',        1),
('Spring Boot',         'Spring Framework, Boot auto-configuration, dependency injection, and AOP',          'leaf',          2),
('Microservices',       'Microservice architecture, service mesh, decomposition, and communication patterns', 'grid',          3),
('Distributed Systems', 'CAP theorem, consensus, replication, partitioning, and fault tolerance',             'globe',         4),
('Apache Kafka',        'Event streaming, consumer groups, exactly-once semantics, and stream processing',    'activity',      5),
('Databases',           'SQL/NoSQL, indexing, query optimization, sharding, and replication',                  'database',      6),
('System Design',       'Large-scale system design, capacity planning, and architecture patterns',            'layout',        7),
('API Design',          'REST, gRPC, GraphQL, API versioning, and backward compatibility',                    'link',          8),
('DevOps & SRE',        'CI/CD, observability, incident management, SLOs, and infrastructure as code',        'terminal',      9),
('Behavioral',          'Leadership, conflict resolution, technical decision-making, and mentoring',          'users',        10);

-- ============================================================
-- Java Core Questions
-- ============================================================
INSERT INTO questions (title, content, category_id, difficulty, target_role, tags) VALUES
(
    'Explain the Java Memory Model and its implications for concurrent programming',
    'Describe the Java Memory Model (JMM), happens-before relationships, and how they affect visibility and ordering of operations across threads. How do volatile, synchronized, and final fields interact with the JMM?',
    1, 'HARD', 'BOTH',
    '["concurrency", "JMM", "volatile", "synchronized", "happens-before"]'
),
(
    'How does the G1 Garbage Collector work and when would you choose it over ZGC?',
    'Explain the internals of G1 GC including region-based heap, mixed collections, and pause time goals. Compare with ZGC for latency-sensitive applications. What tuning parameters matter most in production?',
    1, 'HARD', 'STAFF',
    '["GC", "G1", "ZGC", "JVM", "performance"]'
),
(
    'Virtual Threads in Java 21: Architecture and Production Considerations',
    'Explain how Virtual Threads (Project Loom) work internally. How do they differ from platform threads? What are the implications for thread-per-request architectures? Discuss pinning, carrier threads, and when NOT to use virtual threads.',
    1, 'EXPERT', 'STAFF',
    '["virtual-threads", "loom", "concurrency", "java-21"]'
),
(
    'Explain ConcurrentHashMap internals and its evolution from Java 7 to Java 8+',
    'How does ConcurrentHashMap achieve thread-safety without locking the entire map? Describe the segment-based approach in Java 7 vs the node-based CAS approach in Java 8. When would you use it vs a synchronized HashMap?',
    1, 'MEDIUM', 'SENIOR',
    '["collections", "concurrency", "CAS", "lock-free"]'
),
(
    'Design a custom Thread Pool for a high-throughput event processing system',
    'You need to process 100K events/second with varying processing times. Design a thread pool strategy considering: work stealing, bounded queues, backpressure, monitoring, and graceful shutdown. What are the trade-offs between different queue types (ArrayBlockingQueue vs LinkedBlockingQueue vs SynchronousQueue)?',
    1, 'EXPERT', 'STAFF',
    '["thread-pool", "concurrency", "backpressure", "high-throughput"]'
);

-- ============================================================
-- Spring Boot Questions
-- ============================================================
INSERT INTO questions (title, content, category_id, difficulty, target_role, tags) VALUES
(
    'Explain Spring Boot Auto-Configuration mechanism in depth',
    'How does Spring Boot auto-configuration work under the hood? Explain @EnableAutoConfiguration, spring.factories/AutoConfiguration.imports, @Conditional annotations, and the order of configuration processing. How would you create a custom starter?',
    2, 'HARD', 'BOTH',
    '["auto-configuration", "spring-boot", "starters", "conditional"]'
),
(
    'Design a resilient REST API with Spring Boot handling 10K RPS',
    'You''re building a REST API that must handle 10,000 requests per second with P99 latency under 50ms. Describe your Spring Boot configuration including: connection pooling, thread management, caching strategy, circuit breakers, rate limiting, and monitoring. How would you load test and tune it?',
    2, 'EXPERT', 'STAFF',
    '["performance", "resilience", "spring-boot", "high-throughput"]'
),
(
    'Spring Security: Implementing OAuth2 with JWT for a microservices architecture',
    'Design a complete authentication and authorization flow using Spring Security OAuth2 with JWT tokens. Cover: token issuance, refresh tokens, token validation across services, role-based access control, and securing inter-service communication.',
    2, 'HARD', 'SENIOR',
    '["security", "oauth2", "jwt", "authentication"]'
),
(
    'How does Spring manage transaction propagation in nested service calls?',
    'Explain all transaction propagation levels in Spring. What happens when a REQUIRES_NEW method calls a REQUIRED method? How do self-invocation issues arise with @Transactional proxies? Describe strategies for handling distributed transactions across services.',
    2, 'HARD', 'BOTH',
    '["transactions", "propagation", "AOP", "proxy"]'
),
(
    'Reactive Spring: When to use WebFlux over MVC and the trade-offs',
    'Compare Spring MVC (servlet-based) with Spring WebFlux (reactive). When is the reactive model genuinely beneficial? Discuss backpressure, thread utilization, debugging complexity, and the impact on team productivity. Share production lessons and anti-patterns.',
    2, 'EXPERT', 'STAFF',
    '["webflux", "reactive", "performance", "architecture"]'
);

-- ============================================================
-- Microservices Questions
-- ============================================================
INSERT INTO questions (title, content, category_id, difficulty, target_role, tags) VALUES
(
    'How do you decompose a monolith into microservices?',
    'Describe your approach to identifying service boundaries in a monolithic application. Cover: domain-driven design bounded contexts, the Strangler Fig pattern, data ownership, shared libraries vs duplication, and managing the transition period. What are common mistakes?',
    3, 'HARD', 'BOTH',
    '["decomposition", "DDD", "strangler-fig", "migration"]'
),
(
    'Design a Saga pattern implementation for a distributed order processing system',
    'An e-commerce platform needs to coordinate: inventory reservation, payment processing, shipping, and notification across separate services. Design a saga implementation covering: orchestration vs choreography, compensation logic, failure handling, idempotency, and monitoring.',
    3, 'EXPERT', 'STAFF',
    '["saga", "distributed-transactions", "choreography", "orchestration"]'
),
(
    'Service mesh vs library-based approach for inter-service communication',
    'Compare implementing cross-cutting concerns (retries, circuit breaking, mTLS, observability) using a service mesh (Istio/Linkerd) vs library-based approach (Resilience4j, Spring Cloud). Consider: operational complexity, performance overhead, team expertise, and debugging difficulty.',
    3, 'HARD', 'STAFF',
    '["service-mesh", "istio", "resilience4j", "architecture"]'
),
(
    'Implement the Circuit Breaker pattern with fallback strategies',
    'Explain the Circuit Breaker pattern states (closed, open, half-open) and transition logic. How would you implement it in a Spring Boot service using Resilience4j? Discuss: threshold configuration, fallback strategies, monitoring, and testing circuit breaker behavior.',
    3, 'MEDIUM', 'SENIOR',
    '["circuit-breaker", "resilience4j", "fault-tolerance"]'
),
(
    'API Gateway design for a microservices platform serving 50M daily users',
    'Design an API Gateway layer for a large-scale platform. Cover: routing, authentication, rate limiting, request/response transformation, caching, load balancing, and multi-region deployment. Compare build vs buy (Kong, AWS API Gateway, custom Spring Cloud Gateway).',
    3, 'EXPERT', 'STAFF',
    '["api-gateway", "routing", "rate-limiting", "scalability"]'
);

-- ============================================================
-- Distributed Systems Questions
-- ============================================================
INSERT INTO questions (title, content, category_id, difficulty, target_role, tags) VALUES
(
    'Explain the CAP theorem and its practical implications for system design',
    'Describe the CAP theorem with concrete examples. Why is it often misunderstood? Explain PACELC as a more nuanced model. How do real systems like DynamoDB, Cassandra, and PostgreSQL make their consistency/availability trade-offs?',
    4, 'HARD', 'BOTH',
    '["CAP", "consistency", "availability", "PACELC"]'
),
(
    'Design a distributed consensus mechanism for a leader election system',
    'You need to implement leader election for a cluster of 5 nodes. Explain how Raft consensus works and compare it with ZooKeeper-based approaches. Cover: term numbers, log replication, split-brain prevention, and what happens during network partitions.',
    4, 'EXPERT', 'STAFF',
    '["consensus", "raft", "leader-election", "zookeeper"]'
),
(
    'How do you handle distributed caching with consistency guarantees?',
    'Design a caching strategy for a distributed system. Compare: cache-aside, write-through, write-behind patterns. How do you handle cache invalidation across multiple service instances? Discuss: TTL strategies, thundering herd, cache stampede prevention, and Redis Cluster vs Memcached.',
    4, 'HARD', 'BOTH',
    '["caching", "redis", "consistency", "cache-invalidation"]'
),
(
    'Implement idempotency in a distributed payment processing system',
    'Design an idempotency mechanism for a payment service that handles retries, network failures, and duplicate requests. Cover: idempotency keys, deduplication windows, exactly-once semantics vs at-least-once with idempotency, and database-level guarantees.',
    4, 'HARD', 'SENIOR',
    '["idempotency", "payments", "exactly-once", "reliability"]'
),
(
    'Design a globally distributed system with conflict-free data replication',
    'You need to build a system where users in US, EU, and Asia can write to local regions with eventual consistency. Explain CRDTs, vector clocks, and last-writer-wins strategies. How would you handle conflicting updates to the same entity? What are the trade-offs in latency vs consistency?',
    4, 'EXPERT', 'STAFF',
    '["CRDT", "multi-region", "eventual-consistency", "conflict-resolution"]'
);

-- ============================================================
-- Kafka Questions
-- ============================================================
INSERT INTO questions (title, content, category_id, difficulty, target_role, tags) VALUES
(
    'Explain Kafka consumer groups and partition rebalancing strategies',
    'How do Kafka consumer groups work? Explain the rebalancing process including: eager vs cooperative rebalancing, static group membership, and the impact on message processing during rebalance. How do you minimize rebalance disruption in production?',
    5, 'HARD', 'BOTH',
    '["consumer-groups", "rebalancing", "partitions"]'
),
(
    'Design an exactly-once event processing pipeline with Kafka',
    'Build a pipeline that processes financial transactions requiring exactly-once semantics. Cover: idempotent producers, transactional consumers, the read-process-write pattern, and Kafka Streams exactly-once guarantees. What are the performance implications?',
    5, 'EXPERT', 'STAFF',
    '["exactly-once", "transactions", "idempotent-producer", "kafka-streams"]'
),
(
    'Kafka partition strategy for a multi-tenant event-driven system',
    'Design a partition strategy for a SaaS platform where 1000 tenants produce events with vastly different volumes (top 10 tenants produce 80% of traffic). Address: partition count selection, custom partitioners, hot partition mitigation, and consumer scaling.',
    5, 'HARD', 'STAFF',
    '["partitioning", "multi-tenant", "hot-partitions", "scaling"]'
),
(
    'How does Kafka ensure message ordering and what are the trade-offs?',
    'Explain Kafka''s ordering guarantees at the partition level. What happens to ordering with retries enabled? How do you maintain strict ordering while achieving high throughput? Discuss: max.in.flight.requests.per.connection, idempotent producers, and partition key design.',
    5, 'MEDIUM', 'SENIOR',
    '["ordering", "partitions", "reliability", "throughput"]'
),
(
    'Design a Kafka-based event sourcing architecture with CQRS',
    'Design a system using Kafka as the event store with CQRS pattern. Cover: event schema evolution (Avro/Protobuf with Schema Registry), snapshot strategies, rebuilding read models, handling schema compatibility, and dealing with event store growth over time.',
    5, 'EXPERT', 'STAFF',
    '["event-sourcing", "CQRS", "schema-registry", "avro"]'
);

-- ============================================================
-- Database Questions
-- ============================================================
INSERT INTO questions (title, content, category_id, difficulty, target_role, tags) VALUES
(
    'Explain PostgreSQL indexing strategies for complex query optimization',
    'You have a table with 500M rows and queries are slowing down. Walk through your approach: EXPLAIN ANALYZE interpretation, B-tree vs GIN vs GiST indexes, partial indexes, covering indexes, and index-only scans. How do you balance read performance with write overhead?',
    6, 'HARD', 'BOTH',
    '["postgresql", "indexing", "query-optimization", "EXPLAIN"]'
),
(
    'Design a database sharding strategy for a social media platform',
    'A social media app has 100M users with 10B posts. Design a sharding strategy covering: shard key selection, cross-shard queries (news feed generation), resharding approach, consistent hashing, and handling hot users. Compare horizontal sharding vs vertical partitioning.',
    6, 'EXPERT', 'STAFF',
    '["sharding", "partitioning", "scalability", "social-media"]'
),
(
    'When to choose NoSQL over relational databases and vice versa',
    'Compare PostgreSQL, MongoDB, Cassandra, and DynamoDB for different use cases. Discuss: data model flexibility, consistency models, query patterns, operational complexity, and scaling characteristics. Give concrete examples of when each is the best choice.',
    6, 'MEDIUM', 'SENIOR',
    '["nosql", "postgresql", "cassandra", "dynamodb", "data-modeling"]'
),
(
    'Implement database connection pooling for a high-concurrency Spring Boot application',
    'Configure HikariCP for a Spring Boot app handling 5000 concurrent users. Explain: pool sizing formula (connections = threads * (CPU_time + wait_time) / CPU_time), connection leak detection, statement caching, and monitoring pool health. How does PostgreSQL handle connection overhead?',
    6, 'HARD', 'SENIOR',
    '["connection-pooling", "hikari", "postgresql", "performance"]'
),
(
    'Design a multi-region database architecture with disaster recovery',
    'Design a database architecture for a financial system requiring RPO < 1 second and RTO < 30 seconds across two regions. Cover: synchronous vs asynchronous replication, failover automation, data consistency during failover, and the split-brain problem. Compare PostgreSQL streaming replication vs CockroachDB vs Aurora Global.',
    6, 'EXPERT', 'STAFF',
    '["replication", "disaster-recovery", "multi-region", "high-availability"]'
);

-- ============================================================
-- System Design Questions
-- ============================================================
INSERT INTO questions (title, content, category_id, difficulty, target_role, tags) VALUES
(
    'Design a URL shortener that handles 100M URLs and 10B redirects daily',
    'Design a complete URL shortening service. Cover: encoding strategy, database schema, caching layer, read/write ratio optimization, analytics tracking, abuse prevention, and multi-region deployment. Calculate storage requirements and throughput needs.',
    7, 'MEDIUM', 'SENIOR',
    '["url-shortener", "high-throughput", "caching", "system-design"]'
),
(
    'Design a real-time notification system for 50M concurrent users',
    'Build a notification system supporting push, email, SMS, and in-app notifications. Cover: fan-out strategies (fan-out-on-write vs fan-out-on-read), WebSocket management at scale, notification preferences, delivery guarantees, and rate limiting. How do you handle celebrity users with millions of followers?',
    7, 'EXPERT', 'STAFF',
    '["notifications", "websocket", "fan-out", "real-time"]'
),
(
    'Design a distributed rate limiter for an API gateway',
    'Design a rate limiter that works across multiple API gateway instances. Compare: token bucket, leaky bucket, sliding window counter, and sliding window log algorithms. How do you handle distributed state? Discuss: Redis-based implementation, race conditions, and graceful degradation.',
    7, 'HARD', 'BOTH',
    '["rate-limiter", "api-gateway", "distributed", "redis"]'
),
(
    'Design a search autocomplete system like Google Search',
    'Design a typeahead suggestion system that responds within 100ms. Cover: trie data structure, ranking algorithms, personalization, data collection pipeline, and serving infrastructure. How do you handle: trending queries, multi-language support, and offensive content filtering?',
    7, 'HARD', 'SENIOR',
    '["autocomplete", "trie", "search", "low-latency"]'
),
(
    'Design a distributed task scheduling system like Airflow at scale',
    'Design a workflow orchestration platform handling 1M daily DAG runs. Cover: task dependency resolution, distributed execution, exactly-once task execution, failure recovery, backfill operations, resource management, and multi-tenancy. Compare with existing solutions (Temporal, Airflow, Step Functions).',
    7, 'EXPERT', 'STAFF',
    '["scheduler", "workflow", "DAG", "distributed-execution"]'
);

-- ============================================================
-- API Design Questions
-- ============================================================
INSERT INTO questions (title, content, category_id, difficulty, target_role, tags) VALUES
(
    'Design a versioning strategy for a public REST API',
    'Your company''s API is used by 500 external partners. Design a versioning strategy that balances backward compatibility with the ability to evolve. Compare: URL versioning, header versioning, and content negotiation. How do you handle deprecation, migration guides, and sunset timelines?',
    8, 'HARD', 'BOTH',
    '["api-versioning", "REST", "backward-compatibility"]'
),
(
    'gRPC vs REST vs GraphQL: Making the right choice for inter-service communication',
    'Your platform has 50 microservices. Evaluate gRPC, REST, and GraphQL for internal and external APIs. Discuss: performance characteristics, code generation, streaming support, browser compatibility, tooling ecosystem, and team onboarding. When would you use each?',
    8, 'HARD', 'STAFF',
    '["gRPC", "REST", "GraphQL", "inter-service"]'
);

-- ============================================================
-- DevOps & SRE Questions
-- ============================================================
INSERT INTO questions (title, content, category_id, difficulty, target_role, tags) VALUES
(
    'Design an observability stack for a microservices platform',
    'Design a comprehensive observability solution covering: distributed tracing (OpenTelemetry), metrics (Prometheus/Grafana), structured logging (ELK/Loki), and alerting. How do you correlate traces, metrics, and logs? What SLOs would you define for critical services?',
    9, 'HARD', 'BOTH',
    '["observability", "tracing", "metrics", "SLO"]'
),
(
    'Design a zero-downtime deployment strategy for a stateful service',
    'Your service maintains WebSocket connections and in-memory state. Design a deployment strategy that achieves zero downtime. Cover: blue-green vs canary vs rolling deployments, connection draining, state migration, database schema changes, and rollback procedures.',
    9, 'EXPERT', 'STAFF',
    '["deployment", "zero-downtime", "blue-green", "canary"]'
);

-- ============================================================
-- Behavioral Questions
-- ============================================================
INSERT INTO questions (title, content, category_id, difficulty, target_role, tags) VALUES
(
    'Describe a time you had to make a critical technical decision with incomplete information',
    'Tell me about a situation where you needed to make an important architectural or technical decision under time pressure with incomplete data. How did you evaluate trade-offs? What was the outcome and what would you do differently?',
    10, 'MEDIUM', 'BOTH',
    '["decision-making", "leadership", "trade-offs"]'
),
(
    'How do you drive technical alignment across multiple teams as a Staff engineer?',
    'Describe your approach to building consensus on technical direction when teams have different preferences. How do you write and drive adoption of RFCs/design docs? How do you balance being directive vs collaborative? Give a specific example.',
    10, 'HARD', 'STAFF',
    '["leadership", "influence", "RFC", "alignment"]'
);

-- ============================================================
-- Sample Answers (rich structured content)
-- ============================================================
INSERT INTO answers (question_id, content, author_type) VALUES
(1, '{
    "explanation": "The Java Memory Model (JMM), defined in JSR-133, specifies how threads interact through memory and what behaviors are allowed in concurrent execution. It defines the concept of **happens-before** relationships, which guarantee that memory writes by one specific statement are visible to another specific statement.\n\nKey happens-before rules:\n1. **Program order**: Each action in a thread happens-before every action in that thread that comes later in the program order\n2. **Monitor lock**: An unlock on a monitor happens-before every subsequent lock on that same monitor\n3. **Volatile**: A write to a volatile field happens-before every subsequent read of that same field\n4. **Thread start**: A call to Thread.start() happens-before any action in the started thread\n5. **Thread join**: All actions in a thread happen-before any other thread returns from a join() on that thread\n6. **Transitivity**: If A happens-before B, and B happens-before C, then A happens-before C",
    "codeExample": "// Without proper synchronization - visibility NOT guaranteed\nclass BrokenVisibility {\n    private boolean running = true; // NOT volatile\n    \n    void stop() { running = false; }\n    \n    void run() {\n        while (running) { /* may loop forever on some JVMs */ }\n    }\n}\n\n// Fixed with volatile - establishes happens-before\nclass FixedVisibility {\n    private volatile boolean running = true;\n    \n    void stop() { running = false; } // write happens-before read\n    \n    void run() {\n        while (running) { /* guaranteed to see the update */ }\n    }\n}",
    "tradeoffs": "**volatile vs synchronized**: volatile is lighter weight (no locking) but only guarantees visibility and ordering for single variable reads/writes - it does NOT provide atomicity for compound actions like check-then-act. synchronized provides both mutual exclusion and visibility but at higher cost.\n\n**Performance implications**: Memory barriers inserted by volatile/synchronized prevent certain CPU and compiler optimizations (instruction reordering, store buffering). In hot loops, this can measurably impact throughput.\n\n**final fields**: In the JMM, properly constructed objects with final fields guarantee that all threads see the correct values without additional synchronization - but ONLY if the this reference does not escape during construction.",
    "pitfalls": "1. **Double-checked locking without volatile**: The classic singleton pattern is broken without volatile on the instance field because of possible instruction reordering during object construction.\n2. **Assuming atomicity**: long and double reads/writes are NOT atomic on 32-bit JVMs unless declared volatile.\n3. **this escape in constructors**: If you pass this to another thread in a constructor, that thread may see partially constructed state, even for final fields.\n4. **Happens-before is not about time**: It is about visibility guarantees, not temporal ordering. Two events can happen simultaneously yet have a happens-before relationship.",
    "seniorExpectation": "Should understand volatile, synchronized, and happens-before basics. Can explain why double-checked locking needs volatile. Knows the difference between atomicity and visibility.",
    "staffExpectation": "Deep understanding of JMM spec including memory barriers, CPU cache coherency protocols (MESI), how the JIT compiler reorders instructions, and how to reason about correctness of lock-free algorithms. Should be able to explain why java.util.concurrent classes work correctly at the memory model level.",
    "realWorldScenario": "In a high-frequency trading system, we discovered that a shared configuration object was being read by 200+ threads without synchronization. On our production servers (Xeon with aggressive out-of-order execution), threads were seeing stale values for up to 3 seconds after updates. Adding volatile to the reference fixed the issue, but we ultimately moved to an immutable configuration pattern with atomic reference swaps for zero-contention reads."
}', 'SYSTEM'),

(6, '{
    "explanation": "Spring Boot auto-configuration is the mechanism that automatically configures Spring beans based on the classpath contents, existing beans, and property values. It follows a **convention-over-configuration** philosophy.\n\n**How it works step by step:**\n1. @SpringBootApplication includes @EnableAutoConfiguration\n2. Spring Boot reads META-INF/spring/org.springframework.boot.autoconfigure.AutoConfiguration.imports (or legacy spring.factories)\n3. Each auto-configuration class is a @Configuration annotated with @Conditional annotations\n4. Conditions are evaluated to determine if the configuration should be applied\n5. Auto-configurations are applied AFTER user-defined beans, so user config always wins\n\n**Key @Conditional annotations:**\n- @ConditionalOnClass: Only apply if a class is on the classpath\n- @ConditionalOnMissingBean: Only apply if the user has not defined their own bean\n- @ConditionalOnProperty: Only apply based on a property value",
    "codeExample": "// Custom Spring Boot Starter auto-configuration example\n@AutoConfiguration\n@ConditionalOnClass(MetricsService.class)\n@EnableConfigurationProperties(MetricsProperties.class)\npublic class MetricsAutoConfiguration {\n\n    @Bean\n    @ConditionalOnMissingBean\n    public MetricsService metricsService(MetricsProperties props) {\n        return new MetricsService(props.getEndpoint(), props.getInterval());\n    }\n\n    @Bean\n    @ConditionalOnMissingBean\n    @ConditionalOnProperty(prefix = \"app.metrics\", name = \"tracing-enabled\", havingValue = \"true\")\n    public TracingFilter tracingFilter(MetricsService metricsService) {\n        return new TracingFilter(metricsService);\n    }\n}",
    "tradeoffs": "**Auto-config pros**: Rapid development, sensible defaults, reduced boilerplate, consistent configuration across services.\n\n**Auto-config cons**: Magic behavior can confuse debugging, ordering issues between auto-configurations, startup time increases with many auto-configs on classpath, difficulty understanding what is actually configured.\n\n**Custom starters**: Great for organizational standards but create tight coupling to internal libraries. Version management across teams becomes critical.",
    "pitfalls": "1. **Bean definition ordering**: User beans are processed before auto-configuration, but not necessarily before other user @Configuration classes - use @AutoConfigureBefore/@AutoConfigureAfter for ordering.\n2. **Profile confusion**: Auto-configuration conditions are evaluated at startup and cannot change. Do not confuse with @Profile which is a different mechanism.\n3. **ConditionalOnMissingBean scope**: Only checks the application context, not parent contexts. In web applications with multiple contexts, this can cause surprises.\n4. **Fat JARs and classpath pollution**: Having unnecessary libraries on classpath can trigger unwanted auto-configuration. Use spring-boot-autoconfigure-processor for faster condition evaluation.",
    "seniorExpectation": "Should understand the lifecycle: how conditions are evaluated, why user beans take precedence, and how to debug auto-configuration (--debug flag, ConditionEvaluationReport). Can create a simple custom starter.",
    "staffExpectation": "Should know the internal ordering mechanism, how to profile and optimize startup time, strategies for managing auto-configuration in a large monorepo with many shared starters, and how to design starters that are backward-compatible across Spring Boot major versions.",
    "realWorldScenario": "At scale (200+ microservices), we built a company-wide Spring Boot starter that enforced security policies, observability configuration, and database connection standards. The key challenge was versioning - we used a BOM (Bill of Materials) approach with semantic versioning and provided a migration CLI tool that analyzed services and suggested necessary changes when upgrading starter versions."
}', 'SYSTEM'),

(11, '{
    "explanation": "Decomposing a monolith into microservices is a strategic initiative that requires careful analysis of domain boundaries, data ownership, and organizational structure. The most effective approach combines **Domain-Driven Design (DDD)** for identifying boundaries with the **Strangler Fig pattern** for incremental migration.\n\n**Phase 1: Domain Analysis**\n- Event Storm the existing system to identify bounded contexts\n- Map data ownership and relationships between contexts\n- Identify seams in the codebase where modules have clean interfaces\n\n**Phase 2: Prioritize Extraction**\n- Start with modules that change frequently and independently\n- Avoid extracting shared core domains first\n- Consider team structure (Conway''s Law)\n\n**Phase 3: Strangler Fig Implementation**\n- Place a facade/proxy in front of the monolith\n- Route traffic to new services incrementally\n- Run both implementations in parallel during migration",
    "codeExample": "// Strangler Fig with Spring Cloud Gateway\n@Configuration\npublic class GatewayConfig {\n    @Bean\n    public RouteLocator routes(RouteLocatorBuilder builder) {\n        return builder.routes()\n            // New microservice handles orders\n            .route(\"orders\", r -> r\n                .path(\"/api/orders/**\")\n                .uri(\"lb://order-service\"))\n            // Everything else still goes to monolith\n            .route(\"legacy\", r -> r\n                .path(\"/api/**\")\n                .uri(\"http://monolith:8080\"))\n            .build();\n    }\n}",
    "tradeoffs": "**Benefits of decomposition**: Independent deployability, technology diversity, team autonomy, targeted scaling.\n\n**Costs**: Distributed system complexity (network failures, data consistency), operational overhead (monitoring, debugging), increased latency from network hops, data duplication and synchronization challenges.\n\n**Key decision**: The granularity of services. Too fine-grained leads to a distributed monolith with excessive inter-service communication. Too coarse-grained does not provide the independence benefits.",
    "pitfalls": "1. **Distributed monolith**: If all services must be deployed together or share a database, you have the worst of both worlds.\n2. **Shared database anti-pattern**: Multiple services reading/writing the same tables creates hidden coupling.\n3. **Premature decomposition**: Extracting services before understanding domain boundaries leads to wrong boundaries that are expensive to fix.\n4. **Ignoring data migration**: The hardest part is usually splitting the database, not the code.\n5. **Big bang migration**: Trying to decompose everything at once instead of incrementally is a recipe for failure.",
    "seniorExpectation": "Should understand DDD basics, can identify bounded contexts, knows the Strangler Fig pattern, and can articulate trade-offs. Has experience with at least one monolith-to-microservices migration.",
    "staffExpectation": "Should be able to lead a multi-quarter decomposition initiative. Can design the target architecture, create a phased migration plan with risk mitigation, establish patterns and libraries that other teams will use, and handle cross-cutting concerns (distributed tracing, shared authentication, API governance).",
    "realWorldScenario": "We migrated a 2M LOC Java monolith serving 50M daily active users. The key insight was starting with the ''Order'' bounded context because it had the highest change frequency and clearest data boundaries. We ran the monolith and new order service in parallel for 3 months, using feature flags to gradually shift traffic. The migration took 18 months total for 8 services, with zero downtime."
}', 'SYSTEM');

-- Add more answers for other key questions
INSERT INTO answers (question_id, content, author_type) VALUES
(16, '{
    "explanation": "The CAP theorem, formulated by Eric Brewer, states that a distributed data store can only provide two of three guarantees simultaneously:\n\n- **Consistency (C)**: Every read receives the most recent write or an error\n- **Availability (A)**: Every request receives a non-error response (without guarantee of most recent write)\n- **Partition Tolerance (P)**: The system continues to operate despite network partitions between nodes\n\nSince network partitions ARE inevitable in distributed systems, the real choice is between **CP** (consistency during partitions, sacrificing availability) and **AP** (availability during partitions, sacrificing consistency).\n\n**PACELC** extends CAP: if there is a Partition, choose Availability or Consistency; Else (normal operation), choose Latency or Consistency. This captures the everyday trade-off better since partitions are rare but latency/consistency trade-offs are constant.",
    "codeExample": "// CP System Example - Distributed Lock with ZooKeeper\n// During partition, minority partition cannot acquire locks (unavailable)\npublic class DistributedLock {\n    private final CuratorFramework client;\n    \n    public boolean tryAcquire(String resource, Duration timeout) {\n        InterProcessMutex mutex = new InterProcessMutex(client, \"/locks/\" + resource);\n        return mutex.acquire(timeout.toMillis(), TimeUnit.MILLISECONDS);\n        // Fails if cannot reach quorum - chooses consistency over availability\n    }\n}\n\n// AP System Example - Shopping Cart with DynamoDB\n// During partition, both sides accept writes, merge on recovery\n// Uses last-writer-wins or application-level conflict resolution",
    "tradeoffs": "**CP systems** (ZooKeeper, etcd, traditional RDBMS with sync replication): Strong consistency guarantees, but during partitions some operations will fail or timeout. Suitable for: leader election, distributed locks, financial transactions.\n\n**AP systems** (Cassandra, DynamoDB, CouchDB): Always available for reads and writes, but may return stale data during partitions. Suitable for: shopping carts, social media feeds, analytics.\n\n**In practice**: Most systems are not purely CP or AP - they offer tunable consistency. Cassandra allows per-query consistency levels. DynamoDB offers strongly consistent reads at higher latency.",
    "pitfalls": "1. **CAP is about partitions**: During normal operation, you can have both C and A. CAP only forces a choice DURING a partition.\n2. **Consistency in CAP ≠ ACID consistency**: CAP consistency is linearizability. ACID consistency is about invariants.\n3. **Availability in CAP ≠ high availability**: CAP availability means EVERY node can respond. A system with 99.99% uptime but that rejects writes during partitions is CP, not AP.\n4. **Ignoring the ''normal case''**: PACELC is more useful because it captures latency vs consistency trade-offs during normal operation, which is 99.9% of the time.",
    "seniorExpectation": "Should clearly explain CAP with real system examples. Understands that P is not optional. Can discuss which category common databases fall into and why.",
    "staffExpectation": "Should understand PACELC, tunable consistency models, and be able to design systems that make different consistency choices for different data within the same application. Can reason about the business impact of consistency choices and help teams make informed decisions.",
    "realWorldScenario": "In our e-commerce platform, we used CP (PostgreSQL with synchronous replication) for the payment and inventory services where consistency is critical, and AP (Cassandra) for the product catalog and recommendation services where availability and low latency matter more. The challenge was the order service which needed to coordinate across both - we used the Saga pattern with compensating transactions."
}', 'SYSTEM'),

(21, '{
    "explanation": "Kafka consumer groups enable parallel consumption of topic partitions across multiple consumer instances. Each partition in a topic is assigned to exactly one consumer within a group, providing both parallelism and ordering guarantees per partition.\n\n**Rebalancing** occurs when:\n- A new consumer joins the group\n- An existing consumer leaves (crash or graceful shutdown)\n- New partitions are added to subscribed topics\n- A consumer is considered dead (no heartbeat within session.timeout.ms)\n\n**Rebalancing Strategies:**\n1. **Eager (Stop-the-World)**: All consumers revoke all partitions, then reassignment happens. Causes complete processing stop.\n2. **Cooperative (Incremental)**: Only affected partitions are revoked and reassigned. Other partitions continue processing normally.\n3. **Static Group Membership**: Consumers have a group.instance.id. If a consumer restarts within session.timeout.ms, it gets the same partitions back without triggering a rebalance.",
    "codeExample": "// Cooperative rebalancing configuration\nProperties props = new Properties();\nprops.put(ConsumerConfig.GROUP_ID_CONFIG, \"order-processor\");\nprops.put(ConsumerConfig.PARTITION_ASSIGNMENT_STRATEGY_CONFIG,\n    CooperativeStickyAssignor.class.getName());\n\n// Static group membership to avoid unnecessary rebalances during deployments\nprops.put(ConsumerConfig.GROUP_INSTANCE_ID_CONFIG, \n    \"order-processor-\" + podName); // Use K8s pod name\nprops.put(ConsumerConfig.SESSION_TIMEOUT_MS_CONFIG, \"300000\"); // 5 min for rolling deploys\n\n// Heartbeat tuning\nprops.put(ConsumerConfig.HEARTBEAT_INTERVAL_MS_CONFIG, \"3000\");\nprops.put(ConsumerConfig.MAX_POLL_INTERVAL_MS_CONFIG, \"600000\"); // 10 min for long processing",
    "tradeoffs": "**Eager rebalancing**: Simpler, well-tested, but causes complete processing interruption. For small consumer groups, the pause is negligible.\n\n**Cooperative rebalancing**: Minimal disruption, but more complex state management. May take multiple rebalance rounds to reach final assignment.\n\n**Static membership**: Eliminates most deployment-related rebalances, but requires unique instance IDs and longer session timeouts, meaning truly dead consumers take longer to detect.\n\n**Partition count vs consumer count**: More partitions enable more parallelism but increase rebalance time, metadata overhead, and end-to-end latency.",
    "pitfalls": "1. **max.poll.interval.ms too low**: If processing takes longer than this timeout, the consumer is considered dead and triggers a rebalance, creating a cascade of rebalances.\n2. **Offset commit timing**: During rebalance, uncommitted offsets are lost. Use at-least-once semantics with idempotent processing.\n3. **Consumer lag during rebalance**: Monitor consumer lag closely during deployments. Use static membership for rolling deploys.\n4. **Thread safety**: KafkaConsumer is NOT thread-safe. Use one consumer per thread or the consumer.wakeup() pattern for shutdown.",
    "seniorExpectation": "Should understand consumer groups, partition assignment, and basic rebalance triggers. Can configure consumers for reliable processing and knows common pitfalls like poll interval issues.",
    "staffExpectation": "Should understand cooperative rebalancing internals, can design consumer architectures for large-scale systems (1000+ partitions), knows how to minimize rebalance impact during deployments, and can troubleshoot complex consumer group issues in production.",
    "realWorldScenario": "During a major sale event, our order processing consumers (32 instances, 128 partitions) experienced a cascade of rebalances because some orders triggered slow external API calls exceeding max.poll.interval.ms. We fixed it by: 1) Moving slow processing to a separate thread pool with the consumer only doing dispatch, 2) Switching to cooperative sticky assignor, 3) Adding static group membership for deployment resilience."
}', 'SYSTEM');
