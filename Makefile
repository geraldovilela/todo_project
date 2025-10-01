PHONY: help setup start stop restart logs clean reset db-create db-migrate db-reset

help: ## Show this help message
	@echo "Usage: make [target]"
	@echo ""
	@echo "Available targets:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-15s %s\n", $$1, $$2}'

setup: ## Initial project setup
	@echo "Setting up the project..."
	docker-compose build
	docker-compose run --rm backend mix deps.get
	docker-compose run --rm backend mix ecto.setup
	docker-compose run --rm frontend npm install
	@echo "Setup complete! Run 'make start' to start the application."

start: ## Start all services
	docker-compose up -d
	@echo "Application started!"
	@echo "Frontend: http://localhost:5173"
	@echo "Backend API: http://localhost:4000"
	@echo "Adminer: http://localhost:8080"

stop: ## Stop all services
	docker-compose down

restart: ## Restart all services
	docker-compose restart

logs: ## Show logs for all services
	docker-compose logs -f

logs-backend: ## Show backend logs
	docker-compose logs -f backend

logs-frontend: ## Show frontend logs
	docker-compose logs -f frontend

shell-backend: ## Open shell in backend container
	docker-compose exec backend /bin/sh

shell-frontend: ## Open shell in frontend container
	docker-compose exec frontend /bin/sh

db-create: ## Create database
	docker-compose run --rm backend mix ecto.create

db-migrate: ## Run database migrations
	docker-compose run --rm backend mix ecto.migrate

db-reset: ## Reset database
	docker-compose run --rm backend mix ecto.drop
	docker-compose run --rm backend mix ecto.create
	docker-compose run --rm backend mix ecto.migrate

clean: ## Clean containers and volumes
	docker-compose down -v
	@echo "Containers and volumes removed."

reset: clean setup ## Complete reset and setup
	@echo "Project reset complete!"

test-backend: ## Run backend tests
	docker-compose run --rm backend mix test

test-frontend: ## Run frontend tests
	docker-compose run --rm frontend npm test

build: ## Build for production
	docker-compose -f docker-compose.prod.yml build

deploy: ## Deploy to production
	docker-compose -f docker-compose.prod.yml up -d
