defmodule WorkOS.Tasks.TaskEvent do
  use Ecto.Schema
  import Ecto.Changeset

  @kinds ~w(created updated completed comment)a

  schema "task_events" do
    field :kind, Ecto.Enum, values: @kinds
    field :payload, :map
    belongs_to :task, WorkOS.Tasks.Task
    timestamps(updated_at: false)
  end

  def changeset(e, attrs) do
    e
    |> cast(attrs, [:kind, :payload, :task_id])
    |> validate_required([:kind, :task_id])
  end
end

