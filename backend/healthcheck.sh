#!/bin/bash

# Health check script for backend container
# Used in Dockerfile HEALTHCHECK

set -e

TIMEOUT=10
EXIT_CODE=0

# Check if server is responding
if ! curl -f http://localhost:5000/api/health > /dev/null 2>&1; then
  echo "❌ Backend health check failed"
  exit 1
fi

echo "✅ Backend is healthy"
exit 0
