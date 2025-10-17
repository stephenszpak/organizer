defmodule WorkOS.Application do
  use Application

  @impl true
  def start(_type, _args) do
    children = [
      WorkOS.Repo,
      {Phoenix.PubSub, name: WorkOS.PubSub},
      WorkOSWeb.Telemetry,
      WorkOSWeb.Endpoint,
      {Finch, name: WorkOS.Finch},
      {Oban, Application.compile_env(:work_os, Oban)}
    ]

    opts = [strategy: :one_for_one, name: WorkOS.Supervisor]
    Supervisor.start_link(children, opts)
  end

  @impl true
  def config_change(changed, _new, removed) do
    WorkOSWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end

