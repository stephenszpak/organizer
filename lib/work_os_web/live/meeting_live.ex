defmodule WorkOSWeb.MeetingLive do
  use WorkOSWeb, :live_view
  alias WorkOS.AI.Tools

  def mount(_params, _session, socket) do
    {:ok, assign(socket, recap: nil, assistant_logs: [])}
  end

  def render(assigns) do
    ~H"""
    <h2 class="font-semibold mb-2">Meeting Scribe</h2>
    <form phx-submit="recap">
      <textarea name="notes" class="w-full border rounded p-2" rows="8" placeholder="Paste notes or transcript..."></textarea>
      <button class="mt-2 px-3 py-1 border rounded">Generate Recap</button>
    </form>
    <%= if @recap do %>
      <div class="mt-4 grid grid-cols-3 gap-4">
        <div class="border p-2 rounded">
          <h3 class="font-semibold">Decisions</h3>
          <pre><%= inspect(@recap["decisions"]) %></pre>
        </div>
        <div class="border p-2 rounded">
          <h3 class="font-semibold">Action Items</h3>
          <pre><%= inspect(@recap["action_items"]) %></pre>
        </div>
        <div class="border p-2 rounded">
          <h3 class="font-semibold">Open Questions</h3>
          <pre><%= inspect(@recap["open_questions"]) %></pre>
        </div>
      </div>
    <% end %>
    """
  end

  def handle_event("recap", %{"notes" => notes}, socket) do
    recap = Tools.extract_action_items(%{"notes" => notes})
    {:noreply, assign(socket, recap: recap)}
  end
end

