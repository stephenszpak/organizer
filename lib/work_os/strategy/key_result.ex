defmodule WorkOS.Strategy.KeyResult do
  use Ecto.Schema
  import Ecto.Changeset

  schema "key_results" do
    field :metric, :string
    field :target, :float
    field :current, :float
    field :trend, :string
    field :status, :string
    belongs_to :objective, WorkOS.Strategy.Objective
    timestamps()
  end

  def changeset(kr, attrs) do
    kr
    |> cast(attrs, [:metric, :target, :current, :trend, :status, :objective_id])
    |> validate_required([:metric, :status, :objective_id])
  end
end

