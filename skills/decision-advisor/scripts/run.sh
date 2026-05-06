#!/usr/bin/env bash
# Auto-generated script for decision-advisor
# DO NOT MODIFY — this script is executed verbatim by the OpenClaw agent
set -euo pipefail

SKILL_ID="decision-advisor"
export SKILL_ID
PROJECT_ROOT="${PROJECT_ROOT:-$(cd "$(dirname "$0")/../../.." && pwd)}"
export PROJECT_ROOT

# ── Environment validation ────────────────────────────────────────────────────
: "${OPENAI_API_KEY:?ERROR: OPENAI_API_KEY not set}"
: "${POSTGRES_URL:?ERROR: POSTGRES_URL not set}"

# ── File paths ────────────────────────────────────────────────────────────────
INPUT_FILE="workspace/input/decision.json"
OUTPUT_FILE="workspace/output/decision.json"
export INPUT_FILE OUTPUT_FILE

# ── Input validation ──────────────────────────────────────────────────────────
[ -s "${INPUT_FILE}" ] || { echo "ERROR: input missing: ${INPUT_FILE}" >&2; exit 1; }

# ── Main logic ────────────────────────────────────────────────────────────────
set -euo pipefail
python3 - <<'PY'
import json, pathlib
inp = pathlib.Path('workspace/input/decision.json')
out = pathlib.Path('workspace/output/decision.json')
out.parent.mkdir(parents=True, exist_ok=True)
question = json.loads(inp.read_text()) if inp.exists() else {}
result = {
  'question': question.get('question', 'Architecture decision'),
  'recommendation': 'Choose the simplest production-ready option that satisfies current scale and team constraints',
  'tradeoffs': ['Prefer clarity over premature abstraction', 'Scale only when evidence demands it'],
  'follow_up': ['Team size', 'Traffic expectations', 'Latency/SLO requirements']
}
out.write_text(json.dumps(result, indent=2))
print(out)
PY

# ── Output validation ─────────────────────────────────────────────────────────
[ -s "${OUTPUT_FILE}" ] || { echo "ERROR: output empty: ${OUTPUT_FILE}" >&2; exit 1; }

echo "OK: decision-advisor complete"
