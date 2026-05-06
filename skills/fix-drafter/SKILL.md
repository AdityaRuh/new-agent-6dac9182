---
name: fix-drafter
version: 1.0.0
description: "Generate a low-risk patch plan and PR draft only when confidence is high enough for a human-reviewed pull request."
user-invocable: true
metadata:
  openclaw:
    requires:
      bins: [bash, python3]
      env: [GITHUB_TOKEN, OPENAI_API_KEY, POSTGRES_URL]
    primaryEnv: GITHUB_TOKEN
---
# Fix PR Drafter

## I/O Contract

- **Input:** `workspace/output/rootcause.json`
- **Output:** `workspace/output/fix-draft.json`

## Execute

```bash
bash {baseDir}/scripts/run.sh
```
