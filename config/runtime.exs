import Config

if config_env() == :prod do
  database_url =
    System.get_env("DATABASE_URL") ||
      raise "DATABASE_URL is missing. Example: ecto://USER:PASS@HOST:5432/work_os_prod"

  secret_key_base =
    System.get_env("SECRET_KEY_BASE") ||
      raise "SECRET_KEY_BASE is missing. Generate one with: mix phx.gen.secret"

  config :work_os, WorkOS.Repo,
    url: database_url,
    pool_size: String.to_integer(System.get_env("POOL_SIZE") || "10"),
    ssl: String.downcase(System.get_env("DB_SSL") || "false") == "true"

  config :work_os, WorkOSWeb.Endpoint,
    url: [host: System.get_env("PHX_HOST", "localhost"), port: 443, scheme: "https"],
    secret_key_base: secret_key_base

  config :work_os, :ai,
    model_chat: System.get_env("AI_MODEL_CHAT", "gpt-4o-mini"),
    model_embed: System.get_env("AI_MODEL_EMBED", "text-embedding-3-small"),
    openai_api_key: System.get_env("OPENAI_API_KEY")

  config :work_os, :features,
    local_only: String.downcase(System.get_env("LOCAL_ONLY") || "false") == "true"

  config :work_os, Oban,
    queues: [default: 10, ingestion: 5, digests: 2],
    plugins: [Oban.Plugins.Pruner]
end

defp cron_jobs, do: []
