defmodule WorkOS.Tasks do
  import Ecto.Query, warn: false
  alias WorkOS.Repo
  alias WorkOS.Tasks.Task

  def list_tasks do
    Repo.all(from t in Task, order_by: [desc: t.inserted_at])
  end

  def score_and_rank_tasks(tasks) do
    tasks
    |> Enum.map(fn t ->
      score = (t[:impact] || 0) * 10 - (t[:effort] || 0) * 5
      Map.put(t, :score, score)
    end)
    |> Enum.sort_by(fn t -> {-(t[:score] || 0), t[:priority] || :p2, t[:status] || :todo} end)
  end
end

