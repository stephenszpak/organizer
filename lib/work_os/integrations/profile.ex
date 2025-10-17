defmodule WorkOS.Integrations.Profile do
  use Ecto.Schema
  import Ecto.Changeset

  schema "profiles" do
    field :kind, :string
    field :label, :string
    field :data, :map
    field :enabled, :boolean, default: true
    timestamps()
  end

  def changeset(p, attrs) do
    p
    |> cast(attrs, [:kind, :label, :data, :enabled])
    |> validate_required([:kind, :label])
  end
end

