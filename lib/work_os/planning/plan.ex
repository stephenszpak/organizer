defmodule WorkOS.Planning.Plan do
  use Ecto.Schema
  import Ecto.Changeset

  schema "plans" do
    field :timeframe, :date
    field :notes, :string
    field :status, :string
    has_many :commitments, WorkOS.Planning.Commitment
    has_many :risks, WorkOS.Planning.Risk
    timestamps()
  end

  def changeset(p, attrs) do
    p
    |> cast(attrs, [:timeframe, :notes, :status])
    |> validate_required([:timeframe])
  end
end

