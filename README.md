# 🤖 AutoFix AI

A human-in-the-loop self-healing backend/infrastructure agent that triages errors, diagnoses root cause, proposes high-confidence fixes, drafts PRs, and provides architecture/decision support.

## Quick Start

```bash
git clone git@github.com:${GITHUB_OWNER}/autofix-ai.git
cd autofix-ai

# 1. Configure
cp .env.example .env
# Edit .env with your credentials (see "Required Environment Variables" below)

# 2. One-shot setup: validates env, installs deps, provisions DB, registers cron
chmod +x setup.sh
./setup.sh
```

## Manual Setup (if you prefer step-by-step)

```bash
cp .env.example .env             # then edit it
set -a; source .env; set +a       # load vars into the current shell
bash check-environment.sh         # verify everything required is set
bash install-dependencies.sh      # pip install psycopg2-binary, pyyaml
python3 scripts/data_writer.py provision   # create tables in your schema
openclaw cron add --file cron/scheduled-triage.json
```

## Running

```bash
bash test-workflow.sh             # run every skill in order locally (smoke test)
openclaw cron run --name scheduled-triage    # trigger manually
openclaw cron list                # see registered jobs
openclaw cron runs                # see run history
```

## Required Environment Variables

| Variable | Description |
|----------|-------------|
| `PG_CONNECTION_STRING` | Postgres Connection String |
| `ORG_ID` | Org Id |
| `AGENT_ID` | Agent Id |
| `POSTGRES_URL` | Postgres connection string |
| `POSTGRES_SCHEMA` | Postgres schema name |
| `GITHUB_TOKEN` | GitHub access token |
| `SENTRY_AUTH_TOKEN` | Sentry auth token |
| `OPENAI_API_KEY` | LLM provider API key |
| `CLI_CHANNEL_ENABLED` | CLI/terminal channel |
| `WEB_CHANNEL_ENABLED` | Web app channel |
| `GITHUB_CHANNEL_ENABLED` | GitHub PRs/issues channel |

## Skills

| Skill | Mode | Description |
|-------|------|-------------|
| `data-writer` | Auto | Provision, write, and query the agent database schema via scripts/data_writer.py. Use for all PostgreSQL operations and any result-table persistence. |
| `result-query` | User-invocable | Read stored records from the agent result tables for inspection and follow-up questions. |
| `github-action` | User-invocable | Git branch + PR workflow for syncing agent changes to GitHub. Creates feature branches, commits changes, and opens pull requests against main. NEVER pushes to main directly. MANDATORY for every agent. |
| `triage-ingest` | User-invocable | Ingest logs, Sentry alerts, GitHub issues, and CI failures into a canonical incident record and normalize them for downstream analysis. |
| `rootcause-analyzer` | User-invocable | Analyze evidence, correlate stack traces and recent changes, and produce a high-confidence root-cause hypothesis with supporting evidence. |
| `fix-drafter` | User-invocable | Generate a low-risk patch plan and PR draft only when confidence is high enough for a human-reviewed pull request. |
| `decision-advisor` | User-invocable | Answer architecture questions with practical tradeoffs, decision trees, and scalability guidance without over-engineering. |

## Scheduled Jobs

| Job Name | Schedule | Notes |
|----------|----------|-------|
| `scheduled-triage` | `0 */4 * * *` | Timezone: UTC |


## Architecture

- **Runtime**: OpenClaw AI agent framework
- **Data Layer**: PostgreSQL via `scripts/data_writer.py`
- **Scheduling**: OpenClaw cron
- **Schema**: `org_{org_id}_a_autofix_ai`

## Directory Structure

```
autofix-ai/
├── README.md
├── openclaw.json
├── result-schema.yml
├── env-manifest.yml
├── .env.example
├── requirements.txt
├── .gitignore
├── check-environment.sh
├── install-dependencies.sh
├── test-workflow.sh
├── cron/
├── workflows/
├── scripts/
│   ├── data_writer.py
│   └── github_action.py
├── skills/
└── workspace/
    ├── SOUL.md
    ├── 01_IDENTITY.md
    ├── 02_RULES.md
    ├── 03_SKILLS.md
    ├── 04_TRIGGERS.md
    ├── 05_ACCESS.md
    ├── 06_WORKFLOW.md
    └── 07_REVIEW.md
```
