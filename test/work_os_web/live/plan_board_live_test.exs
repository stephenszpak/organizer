defmodule WorkOSWeb.PlanBoardLiveTest do
  use ExUnit.Case, async: true
  use Phoenix.ConnTest
  import Phoenix.LiveViewTest
  @endpoint WorkOSWeb.Endpoint

  test "renders plan board" do
    conn = build_conn()
    {:ok, view, _html} = live(conn, "/plan")
    assert has_element?(view, "h2", "Time-boxed Blocks")
  end
end

