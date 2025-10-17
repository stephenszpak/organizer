defmodule WorkOSWeb do
  def controller do
    quote do
      use Phoenix.Controller, namespace: WorkOSWeb
      import Plug.Conn
      alias WorkOSWeb.Router.Helpers, as: Routes
    end
  end

  def live_view do
    quote do
      use Phoenix.LiveView, layout: {WorkOSWeb.Layouts, :app}
      alias WorkOSWeb.Components
      import WorkOSWeb.CoreComponents
      unquote(html_helpers())
    end
  end

  def live_component do
    quote do
      use Phoenix.LiveComponent
      import WorkOSWeb.CoreComponents
      unquote(html_helpers())
    end
  end

  def html do
    quote do
      use Phoenix.Component
      import WorkOSWeb.CoreComponents
      unquote(html_helpers())
    end
  end

  defp html_helpers do
    quote do
      import Phoenix.HTML
      import Phoenix.LiveView.Helpers
      import Phoenix.Component
      alias WorkOSWeb.Router.Helpers, as: Routes
    end
  end

  def router do
    quote do
      use Phoenix.Router
      import Plug.Conn
      import Phoenix.Controller
      import Phoenix.LiveView.Router
    end
  end
end

