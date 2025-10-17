defmodule WorkOSWeb.InsightsLive do
  use WorkOSWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, metrics: %{focus_percent: 62, tasks_done: 12}, assistant_logs: [])}
  end

  def render(assigns) do
    ~H"""
    <div class="grid grid-cols-3 gap-4">
      <div class="border p-3 rounded"><h3 class="font-semibold">Focus %</h3><div class="text-3xl"><%= @metrics.focus_percent %>%</div></div>
      <div class="border p-3 rounded"><h3 class="font-semibold">Tasks Done</h3><div class="text-3xl"><%= @metrics.tasks_done %></div></div>
      <div class="border p-3 rounded"><h3 class="font-semibold">KR Deltas</h3><div class="text-sm text-gray-500">Seeded</div></div>
    </div>
    """
  end
end

