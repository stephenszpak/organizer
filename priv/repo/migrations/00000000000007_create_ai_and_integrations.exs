defmodule WorkOS.Repo.Migrations.CreateAiAndIntegrations do
  use Ecto.Migration

  def change do
    create table(:interactions) do
      add :session_id, :uuid, null: false
      add :role, :string, null: false
      add :content, :map
      add :citations, :map
      add :tool_calls, :map
      timestamps()
    end
    create index(:interactions, [:session_id])

    create table(:agent_sessions) do
      add :agent, :string, null: false
      add :state, :map
      add :last_active_at, :utc_datetime
      timestamps()
    end
    create index(:agent_sessions, [:agent])

    create table(:profiles) do
      add :kind, :string, null: false
      add :label, :string, null: false
      add :data, :map
      add :enabled, :boolean, default: true
      timestamps()
    end
    create index(:profiles, [:kind])
  end
end

