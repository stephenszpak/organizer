defmodule WorkOS.AI.Agents.TechLeadAgent do
  def prompt, do: File.read!("priv/prompts/tech_lead.yml")
end

