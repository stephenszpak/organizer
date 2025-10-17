Work OS — Phoenix LiveView app for senior engineers

Quick start
- Prereqs: Docker + Docker Compose.
- Copy .env.example to .env and set SECRET_KEY_BASE (run `mix phx.gen.secret`).
- Start: `make up`. The app listens on http://localhost:4000.
- First-run migrations and seeds occur via the `migrations` one-shot service; if needed, run `make seed`.

Stack
- Elixir >= 1.16, OTP >= 26, Phoenix >= 1.7, LiveView
- Ecto + Postgres 16 with pgvector for embeddings
- Oban for jobs, Req + Finch for HTTP

ENV
- DATABASE_URL, SECRET_KEY_BASE, OPENAI_API_KEY, GITHUB_TOKEN, CALENDAR_ICAL_URL
- EMBEDDING_DIM (default 1536), AI_MODEL_CHAT, AI_MODEL_EMBED, LOCAL_ONLY

Docs
- See ARCHITECTURE.md for contexts, agents, tools, and data flows.
- See OPERATIONS.md for migrations, backups, and vector index upgrades.
- See SECURITY.md for redaction, audit logging, and local-only mode.

Usage
- Plan: propose a weekly plan, approve to create commitments.
- Focus: run a 25-min timer; capture interruptions.
- Tasks: triage inbox; rank by impact x effort.
- Strategy: update objective statuses.
- AI: AskDocs with citations.
- Insights: see focus % and KR deltas.

