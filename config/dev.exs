import Config

config :work_os, WorkOS.Repo,
  url: System.get_env("DATABASE_URL", "ecto://postgres:postgres@localhost:5432/work_os_dev"),
  pool_size: 10

config :work_os, WorkOSWeb.Endpoint,
  http: [ip: {0, 0, 0, 0}, port: String.to_integer(System.get_env("PORT") || "4000")],
  check_origin: false,
  code_reloader: true,
  debug_errors: true,
  secret_key_base: String.duplicate("a", 64),
  watchers: []

config :work_os, :dev_routes, true

config :logger, level: :debug

config :phoenix, :stacktrace_depth, 20

config :phoenix, :plug_init_mode, :runtime

