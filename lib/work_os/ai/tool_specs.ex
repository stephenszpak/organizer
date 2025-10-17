defmodule WorkOS.AI.ToolSpecs do
  @moduledoc """
  JSON specs for tools (names, args) for LLM function-calling.
  """
  def spec do
    [
      %{
        name: "search_knowledge",
        params: %{type: :object, properties: %{query: %{type: :string}, top_k: %{type: :integer}}}
      },
      %{name: "score_and_rank_tasks", params: %{type: :object, properties: %{list: %{type: :array}}}},
      %{name: "propose_week_plan", params: %{type: :object, properties: %{strategy: %{}, availability: %{}, backlog: %{}}}},
      %{name: "create_focus_blocks", params: %{type: :object, properties: %{plan: %{}, dry_run: %{type: :boolean}}}},
      %{name: "summarize_pr", params: %{type: :object, properties: %{input: %{type: :string}}}},
      %{name: "draft_design_outline", params: %{type: :object, properties: %{goal: %{type: :string}, constraints: %{type: :string}}}},
      %{name: "generate_test_plan", params: %{type: :object, properties: %{context: %{type: :string}}}},
      %{name: "extract_action_items", params: %{type: :object, properties: %{notes: %{type: :string}}}},
      %{name: "schedule_on_calendar", params: %{type: :object, properties: %{blocks: %{type: :array}, dry_run: %{type: :boolean}}}},
      %{name: "format_digest", params: %{type: :object, properties: %{period: %{type: :string}}}}
    ]
  end
end

