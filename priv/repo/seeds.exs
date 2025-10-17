alias WorkOS.Repo
alias WorkOS.Strategy.{Objective, KeyResult, Initiative}
alias WorkOS.Tasks.Task
alias WorkOS.Knowledge.{Doc, Chunk, Embedding}

{:ok, obj} = %Objective{} |> Objective.changeset(%{title: "Improve quality", owner: "senior dev", horizon: "qtr", status: "on_track", notes: "Demo objective"}) |> Repo.insert()
{:ok, _kr1} = %KeyResult{} |> KeyResult.changeset(%{objective_id: obj.id, metric: "Bugs", target: 5.0, current: 8.0, trend: "down", status: "at_risk"}) |> Repo.insert()
{:ok, _kr2} = %KeyResult{} |> KeyResult.changeset(%{objective_id: obj.id, metric: "Coverage", target: 85.0, current: 78.0, trend: "up", status: "on_track"}) |> Repo.insert()
{:ok, _i1} = %Initiative{} |> Initiative.changeset(%{objective_id: obj.id, title: "Harden CI", status: "in_progress", notes: "Stabilize"}) |> Repo.insert()
{:ok, _i2} = %Initiative{} |> Initiative.changeset(%{objective_id: obj.id, title: "Refactor core", status: "planned"}) |> Repo.insert()

for i <- 1..10 do
  %Task{}
  |> Task.changeset(%{
    title: "Task #{i}",
    description: "Demo task #{i}",
    impact: Enum.random(1..5),
    effort: Enum.random(1..5),
    priority: Enum.random([:p0, :p1, :p2, :p3]),
    status: Enum.random([:inbox, :todo, :doing, :done]),
    source: "manual",
    tags: ["demo"]
  })
  |> Repo.insert!()
end

{:ok, doc} = %Doc{} |> Doc.changeset(%{source: "local", path_or_url: "README.md", checksum: "seed"}) |> Repo.insert()
chunks = [
  "Work OS helps you plan and focus.",
  "AskDocs searches embedded knowledge with citations.",
  "Focus mode provides a timer and interruption log."
]

Enum.with_index(chunks)
|> Enum.each(fn {t, i} ->
  c = %Chunk{} |> Chunk.changeset(%{doc_id: doc.id, ord: i, text: t}) |> Repo.insert!()
  dim = (System.get_env("EMBEDDING_DIM") || "1536") |> String.to_integer()
  vec = :lists.duplicate(dim, 0.0)
  %Embedding{} |> Embedding.changeset(%{chunk_id: c.id, vector: vec}) |> Repo.insert!()
end)

IO.puts("Seeded demo data.")

