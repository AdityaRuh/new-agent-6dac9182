# Review — Final Summary Before Deployment

## Agent Card

| Field              | Value                          |
|--------------------|--------------------------------|
| **Name**           | 🤖 AutoFix AI |
| **ID**             | `autofix-ai`           |
| **Version**        | 1.0.0 |
| **Scope**          | A human-in-the-loop self-healing backend/infrastructure agent that triages errors, diagnoses root cause, proposes high-confidence fixes, drafts PRs, and provides architecture/decision support.      |
| **Tone**           | pragmatic, calm, precise, engineering-first             |
| **Model**          | gpt-4.1 (primary), gpt-4o-mini (fallback) |
| **Token Budget**   | 2500000 tokens/month |

## Skills Summary

| Skill                     | Mode         |
|---------------------------|--------------|
| Data Writer | 🟢 Auto |
| Result Query | 🟢 Auto |
| GitHub Action | 🟢 Auto |
| Incident Ingestion and Triage | 🟢 Auto |
| Root Cause Analyzer | 🟢 Auto |
| Fix PR Drafter | 🟢 Auto |
| Architecture and Tradeoff Advisor | 🟢 Auto |

## Post-Deployment Checklist

- [ ] Verify connectors are configured and secrets are present
- [ ] Run the demo incident through CLI, GitHub issue, and Sentry flows
- [ ] Confirm PR creation requires human approval
- [ ] Validate the architecture advice mode with a scale-change prompt
- [ ] Check that scheduled triage runs and writes incident records
- [ ] Confirm no direct production deploy path exists
