defmodule WorkOS.AI.AgentSession do
  use Ecto.Schema
  import Ecto.Changeset

  schema "agent_sessions" do
    field :agent, :string
    field :state, :map
    field :last_active_at, :utc_datetime
    timestamps()
  end

  def changeset(a, attrs) do
    a
    |> cast(attrs, [:agent, :state, :last_active_at])
    |> validate_required([:agent])
  end
end

