defmodule WorkOS.Focus.FocusBlock do
  use Ecto.Schema
  import Ecto.Changeset

  schema "focus_blocks" do
    field :start_at, :utc_datetime
    field :end_at, :utc_datetime
    field :outcome, :string
    field :notes, :string
    belongs_to :task, WorkOS.Tasks.Task
    has_many :interruptions, WorkOS.Focus.Interruption
    timestamps()
  end

  def changeset(b, attrs) do
    b
    |> cast(attrs, [:start_at, :end_at, :outcome, :notes, :task_id])
    |> validate_required([:start_at, :task_id])
  end
end

