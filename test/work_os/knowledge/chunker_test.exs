defmodule WorkOS.Knowledge.ChunkerTest do
  use ExUnit.Case, async: true
  alias WorkOS.Knowledge.Chunker

  test "splits long text with overlap" do
    text = String.duplicate("a", 2200)
    chunks = Chunker.chunk(text)
    assert length(chunks) == 3
    assert Enum.all?(chunks, &is_binary/1)
  end
end

