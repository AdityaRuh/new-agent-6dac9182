# Step 3 of 5 — Skills

## Added Skills

| #    | Skill ID                  | Skill Name               | Mode   | Risk Level | Description                |
|------|---------------------------|--------------------------|--------|------------|----------------------------|
| S1   | `data-writer` | Data Writer | Auto | Low | Provision, write, and query the agent database schema via scripts/data_writer.py. Use for all PostgreSQL operations and any result-table persistence. |
| S2   | `result-query` | Result Query | Auto | Low | Read stored records from the agent result tables for inspection and follow-up questions. |
| S3   | `github-action` | GitHub Action | Auto | Low | Git branch + PR workflow for syncing agent changes to GitHub. Creates feature branches, commits changes, and opens pull requests against main. NEVER pushes to main directly. MANDATORY for every agent. |
| S4   | `triage-ingest` | Incident Ingestion and Triage | Auto | Low | Ingest logs, Sentry alerts, GitHub issues, and CI failures into a canonical incident record and normalize them for downstream analysis. |
| S5   | `rootcause-analyzer` | Root Cause Analyzer | Auto | Low | Analyze evidence, correlate stack traces and recent changes, and produce a high-confidence root-cause hypothesis with supporting evidence. |
| S6   | `fix-drafter` | Fix PR Drafter | Auto | Low | Generate a low-risk patch plan and PR draft only when confidence is high enough for a human-reviewed pull request. |
| S7   | `decision-advisor` | Architecture and Tradeoff Advisor | Auto | Low | Answer architecture questions with practical tradeoffs, decision trees, and scalability guidance without over-engineering. |

## Skill Dependencies (Execution Order)

```
data-writer
result-query
github-action
triage-ingest
rootcause-analyzer ← depends on triage-ingest
fix-drafter ← depends on rootcause-analyzer
decision-advisor
```

## Execution Mode Summary

| Mode  | Count          |
|-------|----------------|
| HiTL  | 0              |
| Auto  | 7 |
