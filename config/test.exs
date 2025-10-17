import Config

config :work_os, WorkOS.Repo,
  url: System.get_env("DATABASE_URL", "ecto://postgres:postgres@localhost:5432/work_os_test"),
  pool: Ecto.Adapters.SQL.Sandbox

config :work_os, WorkOSWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: String.duplicate("b", 64),
  server: false

config :logger, level: :warning

