defmodule WorkOS.Planning.Risk do
  use Ecto.Schema
  import Ecto.Changeset

  schema "risks" do
    field :text, :string
    field :severity, :string
    belongs_to :plan, WorkOS.Planning.Plan
    timestamps()
  end

  def changeset(r, attrs) do
    r
    |> cast(attrs, [:text, :severity, :plan_id])
    |> validate_required([:text, :plan_id])
  end
end

