# Quick Docker Command Reference

## Start Application
```bash
docker-compose up -d
# or
make up
```

## Stop Application
```bash
docker-compose down
# or
make down
```

## View Logs
```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f backend
docker-compose logs -f frontend
docker-compose logs -f postgres
```

## Access Containers
```bash
# Backend shell
docker-compose exec backend sh

# Frontend shell
docker-compose exec frontend sh

# PostgreSQL CLI
docker-compose exec postgres psql -U postgres -d mahtab
```

## Database Operations
```bash
# Backup database
docker-compose exec postgres pg_dump -U postgres mahtab > backup.sql

# Restore database
docker-compose exec -T postgres psql -U postgres mahtab < backup.sql

# View database logs
docker-compose logs postgres
```

## Development
```bash
# Watch mode
make logs

# Stop and restart
make restart

# Clean everything
make clean

# Full setup
make install
```

## Troubleshooting
```bash
# Check service status
docker-compose ps

# View resource usage
docker stats

# Rebuild images
docker-compose build --no-cache

# Reset everything
docker-compose down -v
docker-compose up -d
```

## Common Issues

### Port 3000/5000 already in use
```bash
# Find and kill process
lsof -i :3000
kill -9 <PID>

# Or change port in docker-compose.yml
```

### Database connection refused
```bash
# Wait for postgres to start
docker-compose restart backend

# Check postgres logs
docker-compose logs postgres
```

### Frontend can't reach backend
```bash
# Check API URL in frontend .env
# Should be: http://localhost:5000/api

# Verify backend is running
curl http://localhost:5000/api/health
```
