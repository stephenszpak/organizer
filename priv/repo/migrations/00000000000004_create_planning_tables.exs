defmodule WorkOS.Repo.Migrations.CreatePlanningTables do
  use Ecto.Migration

  def change do
    create table(:plans) do
      add :timeframe, :date, null: false
      add :notes, :text
      add :status, :string
      timestamps()
    end

    create table(:commitments) do
      add :plan_id, references(:plans, on_delete: :delete_all), null: false
      add :task_id, references(:tasks, on_delete: :delete_all), null: false
      add :duration_minutes, :integer, null: false
      add :rationale, :text
      timestamps()
    end
    create index(:commitments, [:plan_id])
    create index(:commitments, [:task_id])

    create table(:risks) do
      add :plan_id, references(:plans, on_delete: :delete_all), null: false
      add :text, :text, null: false
      add :severity, :string
      timestamps()
    end
    create index(:risks, [:plan_id])
  end
end

