defmodule WorkOSWeb.PlanBoardLive do
  use WorkOSWeb, :live_view

  alias WorkOS.Planning

  def mount(_params, _session, socket) do
    plans = Planning.list_current_week_plan()
    {:ok, assign(socket, plans: plans, assistant_logs: [])}
  end

  def render(assigns) do
    ~H"""
    <div class="grid grid-cols-2 gap-4">
      <div>
        <h2 class="font-semibold mb-2">Objectives & Initiatives</h2>
        <.badge>Seeded sample</.badge>
      </div>
      <div>
        <h2 class="font-semibold mb-2">Time-boxed Blocks</h2>
        <ul>
          <%= for b <- @plans.blocks do %>
            <li class="border p-2 mb-1 rounded"><%= b.label %> — <%= b.duration %> min</li>
          <% end %>
        </ul>
        <button phx-click="approve" class="mt-2 px-3 py-1 border rounded">Approve → Commitments</button>
      </div>
    </div>
    """
  end

  def handle_event("approve", _params, socket) do
    {:noreply, socket}
  end
end

