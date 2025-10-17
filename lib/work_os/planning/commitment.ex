defmodule WorkOS.Planning.Commitment do
  use Ecto.Schema
  import Ecto.Changeset

  schema "commitments" do
    field :duration_minutes, :integer
    field :rationale, :string
    belongs_to :plan, WorkOS.Planning.Plan
    belongs_to :task, WorkOS.Tasks.Task
    timestamps()
  end

  def changeset(c, attrs) do
    c
    |> cast(attrs, [:duration_minutes, :rationale, :plan_id, :task_id])
    |> validate_required([:duration_minutes, :plan_id, :task_id])
  end
end

