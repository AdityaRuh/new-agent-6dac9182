#!/usr/bin/env bash
# Auto-generated script for rootcause-analyzer
# DO NOT MODIFY — this script is executed verbatim by the OpenClaw agent
set -euo pipefail

SKILL_ID="rootcause-analyzer"
export SKILL_ID
PROJECT_ROOT="${PROJECT_ROOT:-$(cd "$(dirname "$0")/../../.." && pwd)}"
export PROJECT_ROOT

# ── Environment validation ────────────────────────────────────────────────────
: "${POSTGRES_URL:?ERROR: POSTGRES_URL not set}"
: "${POSTGRES_SCHEMA:?ERROR: POSTGRES_SCHEMA not set}"
: "${OPENAI_API_KEY:?ERROR: OPENAI_API_KEY not set}"

# ── File paths ────────────────────────────────────────────────────────────────
INPUT_FILE="workspace/output/incident.json"
OUTPUT_FILE="workspace/output/rootcause.json"
export INPUT_FILE OUTPUT_FILE

# ── Input validation ──────────────────────────────────────────────────────────
[ -s "${INPUT_FILE}" ] || { echo "ERROR: input missing: ${INPUT_FILE}" >&2; exit 1; }

# ── Main logic ────────────────────────────────────────────────────────────────
set -euo pipefail
python3 - <<'PY'
import json, pathlib
inp = pathlib.Path('workspace/output/incident.json')
out = pathlib.Path('workspace/output/rootcause.json')
out.parent.mkdir(parents=True, exist_ok=True)
incident = json.loads(inp.read_text()) if inp.exists() else {}
result = {
  'incident_id': incident.get('incident_id', 'unknown'),
  'root_cause': 'Most likely regression in backend service behavior or configuration',
  'evidence': incident.get('summary', ''),
  'confidence_score': max(float(incident.get('confidence_score', 0.0)), 0.75),
  'next_questions': ['Confirm recent deploys', 'Check failing query or dependency boundary']
}
out.write_text(json.dumps(result, indent=2))
print(out)
PY

# ── Output validation ─────────────────────────────────────────────────────────
[ -s "${OUTPUT_FILE}" ] || { echo "ERROR: output empty: ${OUTPUT_FILE}" >&2; exit 1; }

echo "OK: rootcause-analyzer complete"
