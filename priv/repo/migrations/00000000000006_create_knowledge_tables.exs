defmodule WorkOS.Repo.Migrations.CreateKnowledgeTables do
  use Ecto.Migration

  def change do
    create table(:docs) do
      add :source, :string, null: false
      add :path_or_url, :string, null: false
      add :checksum, :string
      add :embedded_at, :utc_datetime
      timestamps()
    end
    create index(:docs, [:source])

    create table(:chunks) do
      add :doc_id, references(:docs, on_delete: :delete_all), null: false
      add :ord, :integer, null: false
      add :text, :text, null: false
      timestamps()
    end
    create index(:chunks, [:doc_id])

    create table(:embeddings) do
      add :chunk_id, references(:chunks, on_delete: :delete_all), null: false
      add :vector, :vector, null: false
      timestamps(updated_at: false)
    end
    create index(:embeddings, [:chunk_id])

    execute("CREATE INDEX IF NOT EXISTS embeddings_vector_ivfflat_idx ON embeddings USING ivfflat (vector vector_cosine_ops) WITH (lists = 100)", "DROP INDEX IF EXISTS embeddings_vector_ivfflat_idx")
  end
end

