defmodule WorkOS.Strategy.Objective do
  use Ecto.Schema
  import Ecto.Changeset

  schema "objectives" do
    field :title, :string
    field :owner, :string
    field :horizon, :string
    field :status, :string
    field :notes, :string
    has_many :key_results, WorkOS.Strategy.KeyResult
    has_many :initiatives, WorkOS.Strategy.Initiative
    timestamps()
  end

  def changeset(obj, attrs) do
    obj
    |> cast(attrs, [:title, :owner, :horizon, :status, :notes])
    |> validate_required([:title, :status])
  end
end

