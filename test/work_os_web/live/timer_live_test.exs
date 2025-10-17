defmodule WorkOSWeb.TimerLiveTest do
  use ExUnit.Case, async: true
  use Phoenix.ConnTest
  import Phoenix.LiveViewTest
  @endpoint WorkOSWeb.Endpoint

  test "renders timer" do
    conn = build_conn()
    {:ok, view, _html} = live(conn, "/focus")
    assert has_element?(view, "button", "Start")
  end
end

