# Step 5 of 5 — Access

## User Access

### Authorized Teams

| Team               | Access Level | Members (approx) |
|--------------------|-------------|-------------------|
| Engineering | read/write to incidents and approved PR drafts | Developers, DevOps, platform engineers |
| Product/Founders | read-only on recommendations and decisions | Founders, PMs |

### Restricted From

| Team / Role          | Reason                          |
|----------------------|---------------------------------|
| No auto-production-deploy role | Production changes must remain human-approved and PR-based. |
| Frontend-first debugging role | Scope is backend and infrastructure only unless explicitly expanded. |

## HiTL Approvers

| Skill                | Action                         | Approver             | Fallback Approver    |
|----------------------|--------------------------------|----------------------|----------------------|
| fix-drafter | approve PR draft before opening a PR | Repository code owner or on-call engineer | Mark candidate as rejected and record the reason |
| decision-advisor | accept architecture recommendation | Team lead or staff engineer | Request clarification and regenerate recommendation |

## Model Configuration

| Field                | Value                          |
|----------------------|--------------------------------|
| **Primary Model**    | gpt-4.1   |
| **Fallback Model**   | gpt-4o-mini  |

## Token Budget

| Field                  | Value                  |
|------------------------|------------------------|
| **Monthly Budget**     | 2500000 tokens |
| **Alert Threshold**    | 2000000 tokens |
| **Auto-Pause on Limit**| Yes |

## Security & Permissions

| Permission                         | Allowed    |
|------------------------------------|------------|
| github.pull_requests.write | ✅ |
| github.issues.read | ✅ |
| sentry.events.read | ✅ |
| linear.issues.read | ✅ |
| postgres.read_write | ✅ |
| production.deploy | ❌ |
