#!/usr/bin/env bash
# Auto-generated script for fix-drafter
# DO NOT MODIFY — this script is executed verbatim by the OpenClaw agent
set -euo pipefail

SKILL_ID="fix-drafter"
export SKILL_ID
PROJECT_ROOT="${PROJECT_ROOT:-$(cd "$(dirname "$0")/../../.." && pwd)}"
export PROJECT_ROOT

# ── Environment validation ────────────────────────────────────────────────────
: "${GITHUB_TOKEN:?ERROR: GITHUB_TOKEN not set}"
: "${OPENAI_API_KEY:?ERROR: OPENAI_API_KEY not set}"
: "${POSTGRES_URL:?ERROR: POSTGRES_URL not set}"

# ── File paths ────────────────────────────────────────────────────────────────
INPUT_FILE="workspace/output/rootcause.json"
OUTPUT_FILE="workspace/output/fix-draft.json"
export INPUT_FILE OUTPUT_FILE

# ── Input validation ──────────────────────────────────────────────────────────
[ -s "${INPUT_FILE}" ] || { echo "ERROR: input missing: ${INPUT_FILE}" >&2; exit 1; }

# ── Main logic ────────────────────────────────────────────────────────────────
set -euo pipefail
python3 - <<'PY'
import json, pathlib
inp = pathlib.Path('workspace/output/rootcause.json')
out = pathlib.Path('workspace/output/fix-draft.json')
out.parent.mkdir(parents=True, exist_ok=True)
root = json.loads(inp.read_text()) if inp.exists() else {}
confidence = float(root.get('confidence_score', 0.0))
result = {
  'incident_id': root.get('incident_id', 'unknown'),
  'approval_required': True,
  'risk_level': 'low' if confidence >= 0.8 else 'medium',
  'draft_branch': 'autofix/' + str(root.get('incident_id', 'incident')),
  'pr_summary': 'Proposed high-confidence fix for the identified backend issue',
  'confidence_score': confidence
}
out.write_text(json.dumps(result, indent=2))
print(out)
PY

# ── Output validation ─────────────────────────────────────────────────────────
[ -s "${OUTPUT_FILE}" ] || { echo "ERROR: output empty: ${OUTPUT_FILE}" >&2; exit 1; }

echo "OK: fix-drafter complete"
