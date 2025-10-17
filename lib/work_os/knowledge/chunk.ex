defmodule WorkOS.Knowledge.Chunk do
  use Ecto.Schema
  import Ecto.Changeset

  schema "chunks" do
    field :ord, :integer
    field :text, :string
    belongs_to :doc, WorkOS.Knowledge.Doc
    has_one :embedding, WorkOS.Knowledge.Embedding
    timestamps()
  end

  def changeset(c, attrs) do
    c
    |> cast(attrs, [:ord, :text, :doc_id])
    |> validate_required([:ord, :text, :doc_id])
  end
end

