#!/usr/bin/env bash
# Auto-generated script for triage-ingest
# DO NOT MODIFY — this script is executed verbatim by the OpenClaw agent
set -euo pipefail

SKILL_ID="triage-ingest"
export SKILL_ID
PROJECT_ROOT="${PROJECT_ROOT:-$(cd "$(dirname "$0")/../../.." && pwd)}"
export PROJECT_ROOT

# ── Environment validation ────────────────────────────────────────────────────
: "${POSTGRES_URL:?ERROR: POSTGRES_URL not set}"
: "${POSTGRES_SCHEMA:?ERROR: POSTGRES_SCHEMA not set}"
: "${GITHUB_TOKEN:?ERROR: GITHUB_TOKEN not set}"
: "${SENTRY_AUTH_TOKEN:?ERROR: SENTRY_AUTH_TOKEN not set}"
: "${OPENAI_API_KEY:?ERROR: OPENAI_API_KEY not set}"

# ── File paths ────────────────────────────────────────────────────────────────
INPUT_FILE="workspace/input/incident.json"
OUTPUT_FILE="workspace/output/incident.json"
export INPUT_FILE OUTPUT_FILE

# ── Input validation ──────────────────────────────────────────────────────────
[ -s "${INPUT_FILE}" ] || { echo "ERROR: input missing: ${INPUT_FILE}" >&2; exit 1; }

# ── Main logic ────────────────────────────────────────────────────────────────
set -euo pipefail
python3 - <<'PY'
import json, pathlib
inp = pathlib.Path('workspace/input/incident.json')
out = pathlib.Path('workspace/output/incident.json')
out.parent.mkdir(parents=True, exist_ok=True)
incident = json.loads(inp.read_text()) if inp.exists() else {}
incident.setdefault('status', 'triaged')
incident.setdefault('confidence_score', 0.0)
incident.setdefault('summary', 'Normalized incident payload')
out.write_text(json.dumps(incident, indent=2))
print(out)
PY

# ── Output validation ─────────────────────────────────────────────────────────
[ -s "${OUTPUT_FILE}" ] || { echo "ERROR: output empty: ${OUTPUT_FILE}" >&2; exit 1; }

echo "OK: triage-ingest complete"
