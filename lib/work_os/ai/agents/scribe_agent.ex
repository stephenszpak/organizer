defmodule WorkOS.AI.Agents.ScribeAgent do
  def prompt, do: File.read!("priv/prompts/scribe.yml")
end

