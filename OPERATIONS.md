Operations

Migrations
- Run with `docker compose run --rm migrations` or in container `bin/work_os eval 'Elixir.WorkOS.Release.migrate()'`.

Backups
- Use `pg_dump` from the `db` container; mount volumes as needed.

Vector indexes
- Ensure `vector` extension is enabled (migration 00000000000001).
- `embeddings.vector` has ivfflat index; adjust `lists` via migration if dataset scales.

Rotating keys
- Restart app after updating SECRET_KEY_BASE or API keys; configs read at runtime.

Upgrading Postgres vector indexes
- Recreate ivfflat index with new parameters by dropping and creating concurrently (use separate migration with `execute/2`).

