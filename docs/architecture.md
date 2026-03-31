# 🏗️ Architecture — Win Monorepo

## System Overview

```mermaid
graph TD
    subgraph Clients
        WEB["🌐 Web Client<br/>React + TypeScript"]
        MOB["📱 Mobile Client<br/>Android / Kotlin"]
    end

    subgraph Backend
        API["⚡ Go Fiber API<br/>Port 3000"]
        CTRL["Controllers"]
        SVC["Services"]
        REPO["Repositories"]
    end

    subgraph Data
        DB[("🐘 PostgreSQL 17<br/>Port 5432")]
    end

    subgraph Shared
        SPEC["📄 OpenAPI Spec"]
        MIGRATIONS["📂 SQL Migrations"]
    end

    WEB -->|HTTP / REST| API
    MOB -->|HTTP / REST| API
    API --> CTRL --> SVC --> REPO --> DB

    SPEC -.->|generates| WEB
    SPEC -.->|generates| MOB
    MIGRATIONS -.->|initializes| DB
```

## Communication Flow

1. **Web & Mobile clients** communicate with the backend via **REST API** (JSON over HTTP)
2. The **Go Fiber API** follows a clean architecture:
   - **Controllers** — Handle HTTP requests and responses
   - **Services** — Contain business logic
   - **Repositories** — Abstract database operations
3. **PostgreSQL** is the primary data store
4. The **OpenAPI spec** (`shared/contracts/openapi.yaml`) serves as the single source of truth for the API contract

## Local Development

All services can be started simultaneously using Docker Compose:

```bash
docker compose up
```

| Service | URL | Description |
|---------|-----|-------------|
| Web | http://localhost:5173 | React dev server (Vite) |
| Backend | http://localhost:3000 | Go Fiber API |
| Database | localhost:5432 | PostgreSQL |

## Deployment

Services are containerized and can be deployed independently. See `scripts/deploy.sh` for the Docker build & push workflow.
