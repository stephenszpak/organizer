defmodule WorkOS.Strategy do
  import Ecto.Query, warn: false
  alias WorkOS.Repo
  alias WorkOS.Strategy.{Objective, KeyResult, Initiative}

  def sample_tree do
    [%{title: "Ship Q4 quality", status: "on_track", key_results: [%{metric: "Bugs", current: 10, target: 5, status: "at_risk"}], initiatives: [%{title: "Improve E2E tests", status: "in_progress"}]}]
  end

  def create_objective(attrs), do: %Objective{} |> Objective.changeset(attrs) |> Repo.insert()
end

