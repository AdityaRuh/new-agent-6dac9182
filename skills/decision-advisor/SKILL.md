---
name: decision-advisor
version: 1.0.0
description: "Answer architecture questions with practical tradeoffs, decision trees, and scalability guidance without over-engineering."
user-invocable: true
metadata:
  openclaw:
    requires:
      bins: [bash, python3]
      env: [OPENAI_API_KEY, POSTGRES_URL]
    primaryEnv: OPENAI_API_KEY
---
# Architecture and Tradeoff Advisor

## I/O Contract

- **Input:** `workspace/input/decision.json`
- **Output:** `workspace/output/decision.json`

## Execute

```bash
bash {baseDir}/scripts/run.sh
```
