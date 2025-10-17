defmodule WorkOS.Repo.Migrations.CreateStrategyTables do
  use Ecto.Migration

  def change do
    create table(:objectives) do
      add :title, :string, null: false
      add :owner, :string
      add :horizon, :string
      add :status, :string, null: false
      add :notes, :text
      timestamps()
    end
    create index(:objectives, [:status])

    create table(:key_results) do
      add :objective_id, references(:objectives, on_delete: :delete_all), null: false
      add :metric, :string, null: false
      add :target, :float
      add :current, :float
      add :trend, :string
      add :status, :string, null: false
      timestamps()
    end
    create index(:key_results, [:objective_id])

    create table(:initiatives) do
      add :objective_id, references(:objectives, on_delete: :delete_all), null: false
      add :title, :string, null: false
      add :status, :string, null: false
      add :notes, :text
      timestamps()
    end
    create index(:initiatives, [:objective_id])
  end
end

