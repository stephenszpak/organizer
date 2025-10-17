defmodule WorkOS.AI.Agents.CodeReviewerAgent do
  def prompt, do: File.read!("priv/prompts/code_reviewer.yml")
end

