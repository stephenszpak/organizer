defmodule WorkOS.Knowledge.Doc do
  use Ecto.Schema
  import Ecto.Changeset

  schema "docs" do
    field :source, :string
    field :path_or_url, :string
    field :checksum, :string
    field :embedded_at, :utc_datetime
    has_many :chunks, WorkOS.Knowledge.Chunk
    timestamps()
  end

  def changeset(d, attrs) do
    d
    |> cast(attrs, [:source, :path_or_url, :checksum, :embedded_at])
    |> validate_required([:source, :path_or_url])
  end
end

