defmodule WorkOS.Knowledge.Embedding do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key {:id, :binary_id, autogenerate: true}
  @derive {Jason.Encoder, only: [:chunk_id, :vector, :inserted_at]}
  schema "embeddings" do
    field :vector, Pgvector.Ecto.Vector
    belongs_to :chunk, WorkOS.Knowledge.Chunk
    timestamps(updated_at: false)
  end

  def changeset(e, attrs) do
    e
    |> cast(attrs, [:vector, :chunk_id])
    |> validate_required([:vector, :chunk_id])
  end
end

