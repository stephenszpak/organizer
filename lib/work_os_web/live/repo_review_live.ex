defmodule WorkOSWeb.RepoReviewLive do
  use WorkOSWeb, :live_view
  alias WorkOS.AI.Tools

  def mount(_params, _session, socket) do
    {:ok, assign(socket, summary: nil, assistant_logs: [])}
  end

  def render(assigns) do
    ~H"""
    <h2 class="font-semibold mb-2">Repo Review</h2>
    <form phx-submit="summarize">
      <textarea name="diff" class="w-full border rounded p-2" rows="8" placeholder="Paste PR URL or diff..."></textarea>
      <button class="mt-2 px-3 py-1 border rounded">Summarize</button>
    </form>
    <%= if @summary do %>
      <div class="mt-4 grid grid-cols-3 gap-4">
        <div class="border p-2 rounded">
          <h3 class="font-semibold">Summary</h3>
          <pre><%= @summary["summary"] %></pre>
        </div>
        <div class="border p-2 rounded">
          <h3 class="font-semibold">Risks</h3>
          <pre><%= inspect(@summary["risks"]) %></pre>
        </div>
        <div class="border p-2 rounded">
          <h3 class="font-semibold">Tests</h3>
          <pre><%= inspect(@summary["tests"]) %></pre>
        </div>
      </div>
    <% end %>
    """
  end

  def handle_event("summarize", %{"diff" => diff}, socket) do
    summary = Tools.summarize_pr(%{"input" => diff})
    {:noreply, assign(socket, summary: summary)}
  end
end

