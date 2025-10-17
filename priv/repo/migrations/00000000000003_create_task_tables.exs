defmodule WorkOS.Repo.Migrations.CreateTaskTables do
  use Ecto.Migration

  def change do
    create table(:tasks) do
      add :title, :string, null: false
      add :description, :text
      add :impact, :integer
      add :effort, :integer
      add :priority, :string, null: false
      add :status, :string, null: false
      add :source, :string
      add :links, :map
      add :tags, {:array, :string}, default: []
      add :objective_id, references(:objectives)
      timestamps()
    end
    create index(:tasks, [:priority])
    create index(:tasks, [:status])

    create table(:task_events) do
      add :task_id, references(:tasks, on_delete: :delete_all), null: false
      add :kind, :string, null: false
      add :payload, :map
      timestamps(updated_at: false)
    end
    create index(:task_events, [:task_id])
  end
end

