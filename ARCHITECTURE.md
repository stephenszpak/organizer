Architecture

- Contexts: strategy, tasks, planning, focus, knowledge, ai, insights, integrations.
- LiveViews: PlanBoard, Timer, TaskTable, StrategyTree, RepoReview, Meeting, AskDocs, Insights.
- AI Router: function-calling style with deterministic tools; redaction layer wraps inputs; audit logs via interactions table (simple insert sites can be added where calls happen).
- Knowledge: ingestor -> chunker -> embedder; embeddings stored in pgvector; cosine search with ivfflat index.
- Jobs: Oban queues for ingestion and weekly digests; cron in runtime.exs.

Data Flow (ASCII)

User -> LiveView -> AssistantRouter -> Tools
      -> Repo (Ecto) -> Postgres (pgvector)

Tools
- search_knowledge: vector similarity over embeddings
- score_and_rank_tasks: deterministic ranking by impact/effort
- propose_week_plan: returns time-boxed blocks
- create_focus_blocks: expands plan to focus blocks (dry-run)
- summarize_pr: parses diff text and outlines summary/risks/tests
- draft_design_outline, generate_test_plan, extract_action_items, schedule_on_calendar, format_digest

