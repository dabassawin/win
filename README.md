# 🏆 Win — Ultimate Monorepo

A full-stack monorepo powering a **Go Fiber** backend, **React + TypeScript** web client, and **Kotlin Android** mobile app, all backed by **PostgreSQL**.

## 📦 Stack

| Layer | Technology |
|-------|-----------|
| Backend | Go 1.22 + Fiber v2 |
| Web | React 19 + TypeScript (Vite) |
| Mobile | Kotlin (Android) — _placeholder_ |
| Database | PostgreSQL 17 |
| CI/CD | GitHub Actions |
| Containers | Docker + Docker Compose |

## 🗂️ Project Structure

```
win/
├── backend/          → Go Fiber API server
├── clients/
│   ├── web/          → React + TypeScript (Vite)
│   └── mobile/       → Kotlin Android (placeholder)
├── shared/
│   ├── contracts/    → OpenAPI specification
│   ├── design-assets/→ Logos, brand assets
│   └── database/     → SQL migrations
├── scripts/          → Automation scripts
├── docs/             → Architecture & API docs
└── .github/          → CI/CD workflows
```

## 🚀 Quick Start

### Prerequisites

- [Go 1.22+](https://go.dev/dl/)
- [Node.js 20+](https://nodejs.org/)
- [Docker](https://www.docker.com/)

### Option 1: Docker Compose (recommended)

```bash
docker compose up
```

This starts **PostgreSQL**, the **Go backend** (port 3000), and the **React dev server** (port 5173).

### Option 2: Run individually

**Backend:**
```bash
cd backend
cp .env.example .env
go mod tidy
go run cmd/main.go
```

**Web:**
```bash
cd clients/web
npm install
npm run dev
```

### Setup Script

```bash
bash scripts/setup-env.sh
```

## 🔗 Service URLs

| Service | URL |
|---------|-----|
| Web (Vite) | http://localhost:5173 |
| Backend API | http://localhost:3000 |
| Health Check | http://localhost:3000/api/health |
| PostgreSQL | localhost:5432 |

## 📖 Documentation

- [Architecture](docs/architecture.md) — System overview with diagrams
- [API Reference](docs/api-reference.md) — Endpoint documentation
- [OpenAPI Spec](shared/contracts/openapi.yaml) — Machine-readable API contract

## 📱 Mobile Setup

See [clients/mobile/README.md](clients/mobile/README.md) for instructions on initializing the Android Studio Kotlin project.

## 🤝 Contributing

1. Create a feature branch from `main`
2. Make your changes
3. Push and open a Pull Request
4. CI will automatically run tests for affected services
