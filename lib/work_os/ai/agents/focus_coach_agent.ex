defmodule WorkOS.AI.Agents.FocusCoachAgent do
  def prompt, do: File.read!("priv/prompts/focus_coach.yml")
end

