defmodule WorkOS.AI.AssistantRouter do
  @moduledoc """
  Function-calling assistant router. Exposes tool catalog and auditable execution.
  """
  alias WorkOS.AI.Tools
  alias WorkOS.AI.Redaction

  def tools, do: Tools.catalog()

  def call(tool_name, args) do
    redacted_args = Redaction.redact(args)
    {result, meta} = Tools.call(tool_name, redacted_args)
    %{tool: tool_name, input: redacted_args, output: result, meta: meta}
  end
end

