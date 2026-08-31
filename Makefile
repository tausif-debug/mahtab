# Makefile for Mahtab Project

.PHONY: help build up down logs restart clean test lint

help:
	@echo "Mahtab - Business Accounting Web App"
	@echo "======================================"
	@echo ""
	@echo "Available commands:"
	@echo "  make build          Build Docker images"
	@echo "  make up             Start all services"
	@echo "  make down           Stop all services"
	@echo "  make restart        Restart all services"
	@echo "  make logs           View logs from all services"
	@echo "  make logs-backend   View backend logs"
	@echo "  make logs-frontend  View frontend logs"
	@echo "  make logs-db        View database logs"
	@echo "  make shell-backend  Open bash in backend container"
	@echo "  make shell-frontend Open bash in frontend container"
	@echo "  make shell-db       Open psql in database"
	@echo "  make clean          Remove all containers and volumes"
	@echo "  make test           Run tests"
	@echo "  make lint           Run linting"
	@echo ""

build:
	@echo "🐳 Building Docker images..."
	docker-compose build

up:
	@echo "🚀 Starting services..."
	docker-compose up -d
	@echo "✅ Services started!"
	@echo "   Frontend: http://localhost:3000"
	@echo "   Backend: http://localhost:5000/api"

down:
	@echo "⏹️  Stopping services..."
	docker-compose down

restart:
	@echo "🔄 Restarting services..."
	docker-compose restart
	@echo "✅ Services restarted!"

logs:
	docker-compose logs -f

logs-backend:
	docker-compose logs -f backend

logs-frontend:
	docker-compose logs -f frontend

logs-db:
	docker-compose logs -f postgres

shell-backend:
	docker-compose exec backend sh

shell-frontend:
	docker-compose exec frontend sh

shell-db:
	docker-compose exec postgres psql -U postgres -d mahtab

clean:
	@echo "🧹 Cleaning up..."
	docker-compose down -v
	@echo "✅ Cleanup complete!"

setup:
	@echo "📝 Setting up environment..."
	cp .env.docker .env
	cp backend/.env.example backend/.env
	cp frontend/.env.example frontend/.env
	@echo "✅ Environment files created!"
	@echo "⚠️  Please update .env with your configuration"

install:
	make setup
	make build

dev: up
	make logs

prod-build:
	@echo "🔨 Building production images..."
	docker-compose -f docker-compose.yml build --no-cache

ps:
	docker-compose ps

test:
	@echo "🧪 Running tests..."
	docker-compose exec backend npm test
	docker-compose exec frontend npm test

lint:
	@echo "🔍 Running linting..."
	docker-compose exec backend npm run lint
	docker-compose exec frontend npm run lint

backup:
	@echo "💾 Backing up database..."
	docker-compose exec postgres pg_dump -U postgres mahtab > backup_$(shell date +%Y%m%d_%H%M%S).sql
	@echo "✅ Backup complete!"

.DEFAULT_GOAL := help
