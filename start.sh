#!/bin/bash

docker compose up -d

echo "Waiting for n8n to be ready..."

MAX_ATTEMPTS=30
ATTEMPT=0

until curl -s http://localhost:5678/healthz > /dev/null 2>&1; do
  ATTEMPT=$((ATTEMPT + 1))
  if [ "$ATTEMPT" -ge "$MAX_ATTEMPTS" ]; then
    echo "n8n did not become ready after $MAX_ATTEMPTS attempts. Exiting."
    exit 1
  fi
  echo "Attempt $ATTEMPT/$MAX_ATTEMPTS — n8n not ready yet, retrying in 2s..."
  sleep 2
done

echo "n8n is ready! Access it at http://localhost:5678"
