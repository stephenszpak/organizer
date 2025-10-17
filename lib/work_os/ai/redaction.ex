defmodule WorkOS.AI.Redaction do
  @moduledoc """
  Redact secrets and client names before outbound calls.
  """
  def redact(data) when is_binary(data) do
    data
    |> String.replace(~r/(sk-[A-Za-z0-9]{20,})/, "sk-REDACTED")
    |> String.replace(~r/([A-Z][a-z]+\s+(Inc|LLC|Corp|Co)\.?)/, "ClientCo")
  end
  def redact(%{} = map), do: Enum.into(map, %{}, fn {k,v} -> {k, redact(v)} end)
  def redact(list) when is_list(list), do: Enum.map(list, &redact/1)
  def redact(other), do: other
end

