defmodule WorkOSWeb.TaskTableLive do
  use WorkOSWeb, :live_view
  alias WorkOS.Tasks

  def mount(_params, _session, socket) do
    {:ok, assign(socket, tasks: Tasks.list_tasks(), assistant_logs: [])}
  end

  def render(assigns) do
    ~H"""
    <table class="min-w-full border">
      <thead>
        <tr><th class="p-2 border">Title</th><th class="p-2 border">Priority</th><th class="p-2 border">Status</th></tr>
      </thead>
      <tbody>
        <%= for t <- @tasks do %>
          <tr>
            <td class="p-2 border"><%= t.title %></td>
            <td class="p-2 border"><%= t.priority %></td>
            <td class="p-2 border"><%= t.status %></td>
          </tr>
        <% end %>
      </tbody>
    </table>
    """
  end
end

