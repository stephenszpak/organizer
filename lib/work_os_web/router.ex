defmodule WorkOSWeb.Router do
  use WorkOSWeb, :router

  import Phoenix.LiveView.Router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, {WorkOSWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  scope "/", WorkOSWeb do
    pipe_through :browser

    live "/", PlanBoardLive, :index
    live "/plan", PlanBoardLive, :index
    live "/focus", TimerLive, :index
    live "/tasks", TaskTableLive, :index
    live "/strategy", StrategyTreeLive, :index
    live "/ai", AskDocsLive, :index
    live "/insights", InsightsLive, :index
    live "/repo_review", RepoReviewLive, :index
    live "/meeting", MeetingLive, :index
  end

  if Application.compile_env(:work_os, :dev_routes) do
    import Phoenix.LiveDashboard.Router
    scope "/dev" do
      pipe_through :browser
      live_dashboard "/dashboard", metrics: WorkOSWeb.Telemetry
    end
  end
end

