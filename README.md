# Core Platform Bootstrap (`core-platform`)

Centralized Docker Compose orchestrator for all **6 microservices** (`Auth`, `Payment`, `Notification`, `File`, `AI RAG Chatbot`, `Search/Meilisearch`), the **Control Plane ("Mini-Firebase")**, **Caddy API Gateway**, and optional **Ops Monitoring** (Dozzle + Uptime Kuma) — connected to **Supabase PostgreSQL** (isolated schemas) and **Upstash Redis** (TLS `rediss://` with per-service key prefixes).

## Quick Start
```bash
cp .env.example .env
# Fill in your Supabase DATABASE_URL (6543) / DIRECT_URL (5432) and Upstash Redis URL

# 1. Initialize isolated Supabase schemas (one-time)
make init-schemas

# 2. Start infra + core services (Auth, Notification, File)
make up-core

# Or start the entire 6-service platform + Control Plane
make up-all

# 3. Verify health of all active services through Caddy Gateway
make health
```

Windows PowerShell equivalent:
```powershell
.\scripts\platform.ps1 up-all
.\scripts\platform.ps1 health
```

## Gateway Routes (`http://localhost:8080`)
- `/api/auth/*` → `auth-service:10000`
- `/api/payments/*` → `payment-service:8080`
- `/api/notifications/*` → `notification-service:8081`
- `/api/files/*` → `file-service:8082`
- `/api/chat/*` → `ai-chatbot-service:8083`
- `/api/search/*` → `meilisearch:7700`
- `/api/control-plane/*` → `control-plane:8090`
