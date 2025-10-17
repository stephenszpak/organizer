defmodule WorkOS.Repo.Migrations.CreateFocusTables do
  use Ecto.Migration

  def change do
    create table(:focus_blocks) do
      add :task_id, references(:tasks)
      add :start_at, :utc_datetime, null: false
      add :end_at, :utc_datetime
      add :outcome, :text
      add :notes, :text
      timestamps()
    end
    create index(:focus_blocks, [:task_id])

    create table(:interruptions) do
      add :focus_block_id, references(:focus_blocks, on_delete: :delete_all), null: false
      add :occurred_at, :utc_datetime, null: false
      add :note, :text
      add :category, :string
      timestamps(updated_at: false)
    end
    create index(:interruptions, [:focus_block_id])
  end
end

