defmodule WorkOS.AI.Tools do
  @moduledoc """
  Deterministic tool implementations for assistant function-calling.
  """
  import Ecto.Query
  alias WorkOS.{Repo}
  alias WorkOS.Knowledge.{Chunk, Embedding}
  alias WorkOS.Planning
  alias WorkOS.Tasks

  def catalog do
    ~w(search_knowledge score_and_rank_tasks propose_week_plan create_focus_blocks summarize_pr draft_design_outline generate_test_plan extract_action_items schedule_on_calendar format_digest)
  end

  def call("search_knowledge", %{"query" => q, "top_k" => k}) do
    dim = (System.get_env("EMBEDDING_DIM") || "1536") |> String.to_integer()
    qvec = :lists.duplicate(dim, 0.0) # fallback without external calls
    results =
      from(c in Chunk,
        join: e in Embedding, on: e.chunk_id == c.id,
        order_by: fragment("(1 - ( ? <=> ? )) DESC", e.vector, ^qvec),
        limit: ^k,
        select: {c, e}
      )
      |> Repo.all()

    chunks = Enum.map(results, fn {c,_e} -> %{"id" => c.id, "ord" => c.ord, "text" => c.text} end)
    citations = Enum.map(results, fn {c,_e} -> %{source: "doc:"<>to_string(c.doc_id), ord: c.ord, updated_at: c.inserted_at} end)
    {%{"chunks" => chunks, "citations" => citations}, %{count: length(results)}}
  end

  def call("score_and_rank_tasks", %{"list" => list}) do
    scored = Tasks.score_and_rank_tasks(Enum.map(list, &atomize/1))
    {Enum.map(scored, &Map.from_struct/1), %{count: length(scored)}}
  end

  def call("propose_week_plan", %{"strategy" => s, "availability" => a, "backlog" => b}) do
    {Planning.propose_week_plan(s, a, b), %{ok: true}}
  end

  def call("create_focus_blocks", %{"plan" => p} = args) do
    dry = Map.get(args, "dry_run", true)
    {_, blocks} = FocusBlocks.create(p, dry)
    {blocks, %{dry_run: dry}}
  end

  def call("summarize_pr", %{"input" => input}) do
    files = parse_files(input)
    summary = "Changes in #{length(files)} files."
    risks = Enum.map(files, &%{"file" => &1, "risk" => "Check for regressions"})
    tests = Enum.take(Enum.map(files, &"Test #{&1}"), 3)
    {%{"summary" => summary, "risks" => risks, "tests" => tests}, %{files: files}}
  end

  def call("draft_design_outline", %{"goal" => goal, "constraints" => constraints}) do
    outline = %{
      "Context" => goal,
      "Decisions" => ["Keep it simple"],
      "Interfaces" => ["HTTP JSON"],
      "Data Model deltas" => ["Add tables if needed"],
      "Risks" => ["Scope creep"],
      "Test Plan" => ["Unit + Integration"]
    }
    {outline, %{ok: true, constraints: constraints}}
  end

  def call("generate_test_plan", %{"context" => ctx}) do
    tests = [
      %{case: "happy_path", why: "most common"},
      %{case: "invalid_input", why: "robustness"},
      %{case: "edge_cases", why: "boundaries"}
    ]
    {%{"context" => ctx, "tests" => tests}, %{count: length(tests)}}
  end

  def call("extract_action_items", %{"notes" => notes}) do
    ais = Regex.scan(~r/\b(AI|Action|TODO):?\s*(.+)/i, notes) |> Enum.map(fn [_, _, t] -> %{owner: "tbd", due: nil, text: t} end)
    {%{"decisions" => [], "action_items" => ais, "open_questions" => []}, %{count: length(ais)}}
  end

  def call("schedule_on_calendar", %{"blocks" => blocks} = args) do
    dry = Map.get(args, "dry_run", true)
    now = DateTime.utc_now()
    scheduled =
      blocks
      |> Enum.with_index()
      |> Enum.map(fn {b, i} ->
        start = DateTime.add(now, i * 3600, :second)
        stop = DateTime.add(start, (b["duration"] || 30) * 60, :second)
        %{label: b["label"] || "Block", start: start, end: stop}
      end)
    {scheduled, %{dry_run: dry}}
  end

  def call("format_digest", %{"period" => period}) do
    digest = %{
      "period" => period,
      "kr_deltas" => [%{kr: "Quality", delta: "+2"}],
      "focus_percent" => 62,
      "highlights" => ["Shipped feature X"],
      "slips" => ["Deferred refactor"]
    }
    {digest, %{ok: true}}
  end

  def call(name, args), do: {%{"error" => "unknown_tool", "name" => name, "args" => args}, %{ok: false}}

  defp parse_files(text) do
    Regex.scan(~r/^\+\+\+ b\/(.+)$|^diff --git a\/.+ b\/(.+)$/m, text)
    |> Enum.map(fn [_, a, b] -> a || b end)
    |> Enum.uniq()
  end

  defp atomize(%{} = map), do: for({k,v} <- map, into: %{}, do: {to_existing_atom(k) || String.to_atom(to_string(k)), v})
  defp to_existing_atom(k) when is_atom(k), do: k
  defp to_existing_atom(k) when is_binary(k) do
    try do
      String.to_existing_atom(k)
    rescue
      _ -> nil
    end
  end

  defmodule FocusBlocks do
    def create(%{"blocks" => blocks}, dry_run) do
      {:ok, Enum.map(blocks, &Map.put(&1, "scheduled", true)), dry_run}
    end
  end
end

