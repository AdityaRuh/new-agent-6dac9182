#!/usr/bin/env bash
# One-time setup for AutoFix AI.
# Idempotent — safe to run multiple times.
set -euo pipefail

cd "$(dirname "$0")"

echo "Setting up AutoFix AI (autofix-ai)"
echo ""

echo "[1/5] Preparing .env..."
if [ ! -f .env ]; then
    cp .env.example .env
    echo "  created .env from .env.example — EDIT IT before continuing"
    echo "  required vars listed in README.md → 'Required Environment Variables'"
    exit 1
fi
echo "  .env exists"

echo ""
echo "[2/5] Validating environment..."
# shellcheck disable=SC1091
set -a; source .env; set +a
bash check-environment.sh

echo ""
echo "[3/5] Installing Python dependencies..."
bash install-dependencies.sh

echo ""
echo "[4/5] Provisioning database schema..."
python3 scripts/data_writer.py provision

echo ""
echo "[5/5] Registering cron jobs..."
if command -v openclaw >/dev/null 2>&1; then
if openclaw cron list 2>/dev/null | grep -q "^scheduled-triage\b"; then
    echo "  cron job 'scheduled-triage' already registered — skipping"
else
    openclaw cron add --file cron/scheduled-triage.json && echo "  registered cron job 'scheduled-triage'"
fi
else
    echo "  WARNING: 'openclaw' CLI not found in PATH — register cron jobs manually:"
    echo "    openclaw cron add --file cron/scheduled-triage.json"
fi

echo ""
echo "OK: AutoFix AI is ready."
echo ""
echo "Useful commands:"
echo "  bash test-workflow.sh                      # smoke-test all skills locally"
echo "  openclaw cron run --name scheduled-triage    # trigger manually"
echo "  python3 scripts/data_writer.py query --table <name> --limit 10"
