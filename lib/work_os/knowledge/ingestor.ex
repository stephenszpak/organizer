defmodule WorkOS.Knowledge.Ingestor do
  @moduledoc """
  Ingest local files (md, txt) and simple URLs.
  """
  alias WorkOS.Knowledge.{Doc, Chunk}
  alias WorkOS.Repo
  import Ecto.Query

  def ingest_text(source, path_or_url, text) do
    checksum = :crypto.hash(:sha256, text) |> Base.encode16(case: :lower)
    {:ok, doc} = %Doc{} |> Doc.changeset(%{source: source, path_or_url: path_or_url, checksum: checksum}) |> Repo.insert()
    chunks = WorkOS.Knowledge.Chunker.chunk(text)
    Enum.with_index(chunks)
    |> Enum.map(fn {t, i} -> %Chunk{} |> Chunk.changeset(%{ord: i, text: t, doc_id: doc.id}) |> Repo.insert!() end)
  end
end

