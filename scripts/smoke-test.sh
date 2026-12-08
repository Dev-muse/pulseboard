#!/usr/bin/env bash
set -euo pipefail

: "${TARGET_URL:?TARGET_URL is required}"

echo "Checking endpoint: ${TARGET_URL}/healthz"
for i in $(seq 1 18); do
  if curl -fsS "${TARGET_URL}/healthz" >/dev/null; then
    echo "Service is healthy on attempt ${i}."
    exit 0
  fi
  echo "Waiting for service... attempt ${i}/18"
  sleep 10
done

echo "Smoke test failed after 18 attempts." >&2
exit 1
