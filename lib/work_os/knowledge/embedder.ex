defmodule WorkOS.Knowledge.Embedder do
  @moduledoc """
  Create embeddings via OpenAI HTTP if enabled; otherwise, return zeros for dev.
  """
  alias WorkOS.Knowledge.{Embedding, Chunk}
  alias WorkOS.Repo
  require Logger

  @dim (System.get_env("EMBEDDING_DIM") || "1536") |> String.to_integer()

  def embed_chunk(%Chunk{} = chunk) do
    vector =
      case {System.get_env("OPENAI_API_KEY"), Application.get_env(:work_os, :features)[:local_only]} do
        {nil, _} -> zero()
        {_, true} -> zero()
        {key, _} -> call_openai(chunk.text, key)
      end

    %Embedding{}
    |> Embedding.changeset(%{chunk_id: chunk.id, vector: vector})
    |> Repo.insert()
  end

  defp zero, do: :lists.duplicate(@dim, 0.0)

  defp call_openai(text, key) do
    model = Application.get_env(:work_os, :ai)[:model_embed] || "text-embedding-3-small"
    url = "https://api.openai.com/v1/embeddings"
    headers = [
      {"authorization", "Bearer #{key}"},
      {"content-type", "application/json"}
    ]
    body = Jason.encode!(%{input: text, model: model})
    case Req.post(url: url, headers: headers, body: body) do
      {:ok, %{status: 200, body: %{"data" => [%{"embedding" => vec}]}}} -> vec
      other ->
        Logger.warning("embed API error: #{inspect(other)}")
        zero()
    end
  end
end

