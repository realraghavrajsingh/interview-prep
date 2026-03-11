# Interview Prep Platform

A production-ready web application for software engineers preparing for **Senior Software Engineer** and **Staff Software Engineer** interviews, with deep focus on Java, Spring Boot, Microservices, Distributed Systems, Kafka, Databases, and System Design.

## Architecture

```
┌─────────────┐     ┌──────────────────┐     ┌────────────────┐
│   Next.js    │────▶│  Spring Boot API  │────▶│   PostgreSQL   │
│  Frontend    │     │   (Port 8080)     │     │   (Port 5432)  │
│  (Port 3000) │     │                    │     │                │
└─────────────┘     └────────┬───────────┘     └────────────────┘
                             │
                             ▼
                    ┌──────────────────┐
                    │   OpenAI API     │
                    │  (ChatGPT-4o)    │
                    └──────────────────┘
```

## Features

- **Role-based dashboards** — Tailored experience for Senior and Staff engineers
- **Searchable knowledge base** — 35+ questions categorized by domain, difficulty, and role
- **Rich structured answers** — Explanations, code examples, trade-offs, pitfalls, role expectations, and real-world scenarios
- **AI Mentor** — ChatGPT-powered features:
  - **Explain** — Deep explanations tailored to your target role
  - **Mock Interview** — Simulated interviewer with follow-up questions
  - **Answer Review** — Feedback on your written answers with scoring
- **Progress tracking** — Track completion status and confidence level per question
- **Modern dark UI** — Built with Next.js 14, Tailwind CSS, and Lucide icons
- **JWT authentication** — Secure role-based access control
- **Production-ready** — Docker Compose, Flyway migrations, HikariCP, proper error handling

## Tech Stack

| Layer      | Technology                                        |
|------------|---------------------------------------------------|
| Frontend   | Next.js 14, React 18, TypeScript, Tailwind CSS    |
| Backend    | Java 21, Spring Boot 3.2, Spring Security, JPA    |
| Database   | PostgreSQL 16 with JSONB, Flyway migrations       |
| Auth       | JWT (jjwt), BCrypt password hashing               |
| AI         | OpenAI GPT-4o API with contextual prompting       |
| DevOps     | Docker, Docker Compose                            |

## Quick Start

### Prerequisites

- Docker & Docker Compose
- Java 21+ and Maven (for local backend dev)
- Node.js 20+ (for local frontend dev)

### Option 1: Docker Compose (Recommended)

```bash
# Clone and configure
cp .env.example .env
# Edit .env and add your OPENAI_API_KEY (optional - app works in demo mode without it)

# Start all services
docker compose up -d

# Access the application
# Frontend: http://localhost:3000
# Backend API: http://localhost:8080/api
```

### Option 2: Local Development

**1. Start PostgreSQL:**

```bash
docker compose up postgres -d
```

**2. Start the backend:**

```bash
cd backend
./mvnw spring-boot:run
```

**3. Start the frontend:**

```bash
cd frontend
npm install
npm run dev
```

**4. Open http://localhost:3000**

### Getting Started

1. Register an account choosing **Senior** or **Staff** role
2. Browse the question bank — filter by category, difficulty, or role
3. Study structured answers with explanations, code, and trade-offs
4. Use the **AI Mentor** for personalized explanations, mock interviews, or answer reviews
5. Track your progress on the dashboard

## API Endpoints

| Method | Endpoint                        | Auth     | Description                    |
|--------|---------------------------------|----------|--------------------------------|
| POST   | `/api/auth/register`            | Public   | Register new user              |
| POST   | `/api/auth/login`               | Public   | Login and get JWT              |
| GET    | `/api/categories`               | Public   | List all categories            |
| GET    | `/api/questions`                | Public   | Search/filter questions         |
| GET    | `/api/questions/{id}`           | Public   | Get question details           |
| GET    | `/api/questions/{id}/answers`   | Public   | Get structured answers         |
| GET    | `/api/progress`                 | Auth     | Get user's progress            |
| PUT    | `/api/progress/questions/{id}`  | Auth     | Update progress for question   |
| GET    | `/api/progress/dashboard`       | Auth     | Get dashboard statistics       |
| POST   | `/api/chat`                     | Auth     | Send message to AI mentor      |

## Question Categories

1. **Java Core** — JVM internals, concurrency, memory model, garbage collection
2. **Spring Boot** — Auto-configuration, security, transactions, reactive
3. **Microservices** — Decomposition, sagas, circuit breakers, API gateways
4. **Distributed Systems** — CAP theorem, consensus, caching, idempotency
5. **Apache Kafka** — Consumer groups, exactly-once, partitioning, event sourcing
6. **Databases** — Indexing, sharding, connection pooling, replication
7. **System Design** — URL shortener, notifications, rate limiter, search
8. **API Design** — Versioning, gRPC vs REST vs GraphQL
9. **DevOps & SRE** — Observability, zero-downtime deployments
10. **Behavioral** — Technical decision-making, cross-team alignment

## Environment Variables

| Variable                    | Default                    | Description                    |
|-----------------------------|----------------------------|--------------------------------|
| `SPRING_DATASOURCE_URL`    | `jdbc:postgresql://...`    | PostgreSQL connection URL      |
| `SPRING_DATASOURCE_USERNAME`| `interview_user`          | Database username              |
| `SPRING_DATASOURCE_PASSWORD`| `interview_secret`        | Database password              |
| `JWT_SECRET`                | (change in production!)    | JWT signing secret (min 32ch)  |
| `OPENAI_API_KEY`            | (empty = demo mode)        | OpenAI API key for AI features |
| `NEXT_PUBLIC_API_URL`       | `http://localhost:8080/api`| Backend API URL                |

## Project Structure

```
interview-prep/
├── backend/                          # Spring Boot API
│   ├── src/main/java/.../
│   │   ├── config/                   # Security, CORS, OpenAI config
│   │   ├── controller/               # REST controllers
│   │   ├── dto/                      # Request/Response DTOs
│   │   ├── entity/                   # JPA entities
│   │   ├── repository/               # Spring Data repositories
│   │   ├── security/                 # JWT filter, token provider
│   │   └── service/                  # Business logic, AI mentor
│   └── src/main/resources/
│       ├── application.yml           # Configuration
│       └── db/migration/             # Flyway SQL migrations
├── frontend/                         # Next.js App
│   └── src/
│       ├── app/                      # Pages (dashboard, questions, chat, auth)
│       ├── components/               # Reusable UI components
│       └── lib/                      # API client, auth context, types
├── docker-compose.yml                # Full stack orchestration
└── README.md
```

## License

MIT
