defmodule WorkOSWeb.Components.AssistantPanel do
  use WorkOSWeb, :html

  attr :open, :boolean, default: true
  attr :logs, :list, default: []
  def panel(assigns) do
    ~H"""
    <aside class={"fixed right-0 top-0 h-full w-96 bg-white border-l shadow-lg p-4 overflow-y-auto #{if @open, do: "", else: "hidden"}">
      <h3 class="font-semibold mb-2">Assistant</h3>
      <div id="assistant-chat" class="space-y-2 mb-4">
        <%= for log <- @logs do %>
          <div class="text-xs text-gray-600">
            <div class="font-mono">tool: <%= log.tool %></div>
            <div>why: <%= log.why %></div>
            <pre class="bg-gray-50 p-2 rounded overflow-x-auto"><%= inspect(log.result, limit: 1000) %></pre>
          </div>
        <% end %>
      </div>
      <form phx-submit="assistant_send">
        <textarea name="message" class="w-full border rounded p-2" rows="3" placeholder="Ask…" />
        <button class="mt-2 px-3 py-1 border rounded">Send</button>
      </form>
    </aside>
    """
  end
end

