defmodule WorkOSWeb.CoreComponents do
  use Phoenix.Component
  import Phoenix.LiveView

  attr :href, :string, default: nil
  slot :inner_block
  def nav_link(assigns) do
    ~H"""
    <a href={@href} class="px-3 py-2 hover:underline"><%= render_slot(@inner_block) %></a>
    """
  end

  slot :inner_block
  def badge(assigns) do
    ~H"""
    <span class="inline-block rounded bg-gray-100 text-gray-800 text-xs px-2 py-1 border"><%= render_slot(@inner_block) %></span>
    """
  end
end

