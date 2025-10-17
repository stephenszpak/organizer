defmodule WorkOS.AI.Agents.PlannerAgent do
  @moduledoc "Planner agent prompt loader"
  def prompt, do: File.read!("priv/prompts/planner.yml")
end

