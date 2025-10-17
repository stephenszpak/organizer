defmodule WorkOS.AI.Interaction do
  use Ecto.Schema
  import Ecto.Changeset

  schema "interactions" do
    field :session_id, :binary_id
    field :role, :string
    field :content, :map
    field :citations, :map
    field :tool_calls, :map
    timestamps()
  end

  def changeset(i, attrs) do
    i
    |> cast(attrs, [:session_id, :role, :content, :citations, :tool_calls])
    |> validate_required([:session_id, :role])
  end
end

