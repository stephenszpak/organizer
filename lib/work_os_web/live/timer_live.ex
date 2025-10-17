defmodule WorkOSWeb.TimerLive do
  use WorkOSWeb, :live_view
  alias WorkOS.Focus

  def mount(_params, _session, socket) do
    {:ok, assign(socket, remaining: 25 * 60, running: false, current_task: Focus.sample_task(), assistant_logs: [])}
  end

  def render(assigns) do
    ~H"""
    <div class="flex flex-col items-center">
      <h2 class="text-6xl font-mono"><%= div(@remaining,60) %>:<%= rem(@remaining,60) |> String.pad_leading(2, "0") %></h2>
      <div class="mt-4">
        <button phx-click="toggle" class="px-4 py-2 border rounded"><%= if @running, do: "Pause", else: "Start" %></button>
        <button phx-click="reset" class="ml-2 px-4 py-2 border rounded">Reset</button>
      </div>
      <div class="mt-6 w-full max-w-xl">
        <h3 class="font-semibold mb-2">Now</h3>
        <div class="border p-3 rounded"><%= @current_task.title %></div>
      </div>
    </div>
    """
  end

  def handle_event("toggle", _params, socket) do
    {:noreply, update(socket, :running, &(!&1))}
  end

  def handle_event("reset", _params, socket) do
    {:noreply, assign(socket, remaining: 25 * 60, running: false)}
  end
end

