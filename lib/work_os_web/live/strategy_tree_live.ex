defmodule WorkOSWeb.StrategyTreeLive do
  use WorkOSWeb, :live_view
  alias WorkOS.Strategy

  def mount(_params, _session, socket) do
    {:ok, assign(socket, objectives: Strategy.sample_tree(), assistant_logs: [])}
  end

  def render(assigns) do
    ~H"""
    <div>
      <%= for obj <- @objectives do %>
        <div class="mb-4">
          <h3 class="font-semibold"><%= obj.title %> <.badge><%= obj.status %></.badge></h3>
          <div class="ml-4">
            <p class="text-sm text-gray-600">KRs</p>
            <ul class="ml-4 list-disc">
            <%= for kr <- obj.key_results do %>
              <li><%= kr.metric %>: <%= kr.current %>/<%= kr.target %> (<%= kr.status %>)</li>
            <% end %>
            </ul>
            <p class="text-sm text-gray-600 mt-2">Initiatives</p>
            <ul class="ml-4 list-disc">
            <%= for i <- obj.initiatives do %>
              <li><%= i.title %> (<%= i.status %>)</li>
            <% end %>
            </ul>
          </div>
        </div>
      <% end %>
    </div>
    """
  end
end

