---
name: triage-ingest
version: 1.0.0
description: "Ingest logs, Sentry alerts, GitHub issues, and CI failures into a canonical incident record and normalize them for downstream analysis."
user-invocable: true
metadata:
  openclaw:
    requires:
      bins: [bash, python3]
      env: [POSTGRES_URL, POSTGRES_SCHEMA, GITHUB_TOKEN, SENTRY_AUTH_TOKEN, OPENAI_API_KEY]
    primaryEnv: POSTGRES_URL
---
# Incident Ingestion and Triage

## I/O Contract

- **Input:** `workspace/input/incident.json`
- **Output:** `workspace/output/incident.json`

## Execute

```bash
bash {baseDir}/scripts/run.sh
```
