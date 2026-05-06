# Step 4 of 5 — Triggers

## Active Triggers

### trigger-1 — Manual CLI or web command to triage an incident or ask an architecture question.

| Field       | Value                              |
|-------------|------------------------------------|
| **Type**    | command                     |
| **Status**  | enabled                   |
| **Channel** | CLI/web |

**Sample User Queries This Trigger Handles:**

- "triage latest failure"
- "should we choose SQL or NoSQL?"

---

### trigger-2 — New GitHub issue about a backend bug or failure.

| Field       | Value                              |
|-------------|------------------------------------|
| **Type**    | issue                     |
| **Status**  | enabled                   |
| **Channel** | GitHub |

---

### trigger-3 — CI or PR checks fail and a root-cause analysis is needed.

| Field       | Value                              |
|-------------|------------------------------------|
| **Type**    | ci_failure                     |
| **Status**  | enabled                   |
| **Channel** | GitHub |

---

### trigger-4 — New Sentry alert or spike is detected.

| Field       | Value                              |
|-------------|------------------------------------|
| **Type**    | sentry                     |
| **Status**  | enabled                   |
| **Channel** | Sentry |

---

### trigger-5 — Periodic sweep for unresolved incidents and stale findings.

| Field       | Value                              |
|-------------|------------------------------------|
| **Type**    | cron                     |
| **Status**  | enabled                   |
| **Frequency**   | Every 4 hours UTC                       |
| **Cron**        | `0 */4 * * *`                        |

