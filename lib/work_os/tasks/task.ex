defmodule WorkOS.Tasks.Task do
  use Ecto.Schema
  import Ecto.Changeset

  @priorities ~w(p0 p1 p2 p3)a
  @statuses ~w(inbox todo doing done blocked)a

  schema "tasks" do
    field :title, :string
    field :description, :string
    field :impact, :integer
    field :effort, :integer
    field :priority, Ecto.Enum, values: @priorities
    field :status, Ecto.Enum, values: @statuses
    field :source, :string
    field :links, :map
    field :tags, {:array, :string}
    belongs_to :objective, WorkOS.Strategy.Objective
    has_many :events, WorkOS.Tasks.TaskEvent
    timestamps()
  end

  def changeset(t, attrs) do
    t
    |> cast(attrs, [:title, :description, :impact, :effort, :priority, :status, :source, :links, :tags, :objective_id])
    |> validate_required([:title, :priority, :status])
  end
end

