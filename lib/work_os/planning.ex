defmodule WorkOS.Planning do
  import Ecto.Query, warn: false
  alias WorkOS.Repo
  alias WorkOS.Planning.{Plan, Commitment, Risk}

  def list_current_week_plan do
    # Demo structure; later query by current week
    %{blocks: [%{label: "Deep Work", duration: 90}, %{label: "Code Review", duration: 60}]}
  end

  def propose_week_plan(strategy, availability, backlog) do
    blocks = [
      %{label: "Objective Push", duration: 90},
      %{label: "Feature Work", duration: 60},
      %{label: "Cleanup", duration: 30}
    ]
    %{blocks: blocks, cuts: [], defers: [], risks: ["Carry-over risk if emergencies"]}
  end
end

