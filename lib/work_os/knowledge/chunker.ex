defmodule WorkOS.Knowledge.Chunker do
  @moduledoc """
  Simple chunker ~1000 chars with 200 overlap as a proxy for tokens.
  """
  @chunk 1000
  @overlap 200
  def chunk(text) when is_binary(text) do
    do_chunk(String.trim(text), []) |> Enum.reverse()
  end

  defp do_chunk(<<>>, acc), do: acc
  defp do_chunk(text, acc) do
    len = String.length(text)
    if len <= @chunk do
      [text | acc]
    else
      part = String.slice(text, 0, @chunk)
      rest = String.slice(text, @chunk-@overlap, len)
      do_chunk(rest, [part | acc])
    end
  end
end

