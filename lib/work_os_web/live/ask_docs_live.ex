defmodule WorkOSWeb.AskDocsLive do
  use WorkOSWeb, :live_view

  alias WorkOS.AI.Tools

  def mount(_params, _session, socket) do
    {:ok, assign(socket, query: "", answer: nil, citations: [], assistant_logs: [])}
  end

  def render(assigns) do
    ~H"""
    <h2 class="font-semibold mb-2">Ask Docs</h2>
    <form phx-submit="ask">
      <input type="text" name="q" value={@query} class="border rounded p-2 w-full" placeholder="Search knowledge base" />
    </form>
    <%= if @answer do %>
      <div class="mt-4">
        <div class="prose"><%= @answer %></div>
        <h4 class="font-semibold mt-4">Citations</h4>
        <ul class="list-disc ml-5">
          <%= for c <- @citations do %>
            <li><%= c[:source] %> @ chunk <%= c[:ord] %> (updated: <%= c[:updated_at] %>)</li>
          <% end %>
        </ul>
      </div>
    <% end %>
    """
  end

  def handle_event("ask", %{"q" => q}, socket) do
    %{"chunks" => chunks, "citations" => citations} = Tools.search_knowledge(%{"query" => q, "top_k" => 5})
    answer = Enum.map(chunks, & &1["text"]) |> Enum.join("\n\n")
    {:noreply, assign(socket, query: q, answer: answer, citations: citations)}
  end
end

