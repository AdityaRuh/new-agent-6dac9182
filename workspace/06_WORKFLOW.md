# Workflow — End-to-End Process Flow

Executed by the [Lobster runtime](https://github.com/openclaw/lobster) via `lobster run workflows/main.yaml`.
Steps run **sequentially** in the order shown below.

## Workflow Steps

1. **provision-schema** → `run: python3 scripts/data_writer.py provision` (timeout_ms=30000)
2. **receive-incident** → skill `triage-ingest` (stdin=workspace/input/incident.json, when=event == 'issue' || event == 'sentry' || event == 'ci_failure' || event == 'command', timeout_ms=120000, retry=1)
3. **analyze-root-cause** → skill `rootcause-analyzer` (stdin=workspace/output/incident.json, timeout_ms=120000, retry=1)
4. **prepare-fix** → skill `fix-drafter` (stdin=workspace/output/rootcause.json, when=output.confidence_score >= 0.8, timeout_ms=120000, retry=0)
5. **human-approval** → approval gate: required (when=output.approval_required == true)
6. **architecture-advice** → skill `decision-advisor` (stdin=workspace/input/decision.json, when=event == 'command' && input.mode == 'architecture', timeout_ms=120000, retry=1)

## Diagram

```
provision-schema → receive-incident → analyze-root-cause → prepare-fix → human-approval → architecture-advice
```
