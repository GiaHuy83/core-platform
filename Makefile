.PHONY: up-infra up-core up-all up-ops down logs health init-schemas

COMPOSE = docker compose

up-infra:
	$(COMPOSE) --profile infra up -d

up-core:
	$(COMPOSE) --profile infra --profile core up -d --build

up-all:
	$(COMPOSE) --profile infra --profile core --profile commerce --profile ai --profile control-plane up -d --build

up-ops:
	$(COMPOSE) --profile ops up -d

down:
	$(COMPOSE) --profile infra --profile core --profile commerce --profile ai --profile control-plane --profile ops down

logs:
	$(COMPOSE) logs -f --tail=100

init-schemas:
	@echo "Apply scripts/init-schemas.sql to your Supabase DIRECT_URL (port 5432):"
	psql "$$CONTROL_PLANE_DIRECT_URL" -f scripts/init-schemas.sql

health:
	@echo "Checking Gateway & Microservice Health..."
	@for path in /health /api/auth/healthz/ready /api/payments/health /api/notifications/health /api/files/health /api/chat/health /api/search/health /api/geo/health /api/control-plane/health; do \
		code=$$(curl -s -o /dev/null -w "%{http_code}" "http://localhost:$${GATEWAY_HTTP_PORT:-8080}$$path"); \
		printf "  %-32s -> HTTP %s\n" "$$path" "$$code"; \
	done
