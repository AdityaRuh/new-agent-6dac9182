#!/usr/bin/env bash
# Check required environment variables are set.
set -euo pipefail

missing=0
if [ -z "${PG_CONNECTION_STRING:-}" ]; then echo "MISSING: PG_CONNECTION_STRING"; missing=$((missing+1)); fi
if [ -z "${ORG_ID:-}" ]; then echo "MISSING: ORG_ID"; missing=$((missing+1)); fi
if [ -z "${AGENT_ID:-}" ]; then echo "MISSING: AGENT_ID"; missing=$((missing+1)); fi
if [ -z "${POSTGRES_URL:-}" ]; then echo "MISSING: POSTGRES_URL"; missing=$((missing+1)); fi
if [ -z "${POSTGRES_SCHEMA:-}" ]; then echo "MISSING: POSTGRES_SCHEMA"; missing=$((missing+1)); fi
if [ -z "${GITHUB_TOKEN:-}" ]; then echo "MISSING: GITHUB_TOKEN"; missing=$((missing+1)); fi
if [ -z "${SENTRY_AUTH_TOKEN:-}" ]; then echo "MISSING: SENTRY_AUTH_TOKEN"; missing=$((missing+1)); fi
if [ -z "${OPENAI_API_KEY:-}" ]; then echo "MISSING: OPENAI_API_KEY"; missing=$((missing+1)); fi
if [ -z "${CLI_CHANNEL_ENABLED:-}" ]; then echo "MISSING: CLI_CHANNEL_ENABLED"; missing=$((missing+1)); fi
if [ -z "${WEB_CHANNEL_ENABLED:-}" ]; then echo "MISSING: WEB_CHANNEL_ENABLED"; missing=$((missing+1)); fi
if [ -z "${GITHUB_CHANNEL_ENABLED:-}" ]; then echo "MISSING: GITHUB_CHANNEL_ENABLED"; missing=$((missing+1)); fi

if [ $missing -gt 0 ]; then
    echo "$missing required env var(s) missing"
    exit 1
fi
echo "OK: all required env vars set"
