import Config

config :work_os,
  ecto_repos: [WorkOS.Repo]

config :work_os, WorkOSWeb.Endpoint,
  url: [host: "localhost"],
  render_errors: [formats: [html: WorkOSWeb.ErrorHTML, json: WorkOSWeb.ErrorJSON], layout: false],
  pubsub_server: WorkOS.PubSub,
  live_view: [signing_salt: "SIGN_SALT"]

config :logger, :console,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

config :phoenix, :json_library, Jason

config :work_os, Oban,
  queues: [default: 10, ingestion: 5, digests: 2],
  plugins: [Oban.Plugins.Pruner]

config :req, :user_agent, "work_os/0.1.0"

config :work_os, :ai,
  model_chat: System.get_env("AI_MODEL_CHAT", "gpt-4o-mini"),
  model_embed: System.get_env("AI_MODEL_EMBED", "text-embedding-3-small")

config :work_os, :features,
  local_only: false

import_config "#{config_env()}.exs"

