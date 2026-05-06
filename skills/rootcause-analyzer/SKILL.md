---
name: rootcause-analyzer
version: 1.0.0
description: "Analyze evidence, correlate stack traces and recent changes, and produce a high-confidence root-cause hypothesis with supporting evidence."
user-invocable: true
metadata:
  openclaw:
    requires:
      bins: [bash, python3]
      env: [POSTGRES_URL, POSTGRES_SCHEMA, OPENAI_API_KEY]
    primaryEnv: OPENAI_API_KEY
---
# Root Cause Analyzer

## I/O Contract

- **Input:** `workspace/output/incident.json`
- **Output:** `workspace/output/rootcause.json`

## Execute

```bash
bash {baseDir}/scripts/run.sh
```
