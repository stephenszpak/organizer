defmodule WorkOS.Strategy.Initiative do
  use Ecto.Schema
  import Ecto.Changeset

  schema "initiatives" do
    field :title, :string
    field :status, :string
    field :notes, :string
    belongs_to :objective, WorkOS.Strategy.Objective
    timestamps()
  end

  def changeset(i, attrs) do
    i
    |> cast(attrs, [:title, :status, :notes, :objective_id])
    |> validate_required([:title, :status, :objective_id])
  end
end

