defmodule WorkOS.AI.ToolsTest do
  use ExUnit.Case, async: true
  alias WorkOS.AI.Tools

  test "summarize_pr parses files from diff" do
    diff = """
    diff --git a/lib/a.ex b/lib/a.ex
    +++ b/lib/a.ex
    diff --git a/lib/b.ex b/lib/b.ex
    +++ b/lib/b.ex
    """
    {res, meta} = Tools.call("summarize_pr", %{"input" => diff})
    assert is_map(res)
    assert length(meta.files) == 2
  end

  test "score_and_rank_tasks sorts by impact/effort" do
    {res, _} = Tools.call("score_and_rank_tasks", %{"list" => [%{"impact" => 5, "effort" => 1, "priority" => :p1}, %{"impact" => 1, "effort" => 5, "priority" => :p1}]})
    assert hd(res)[:impact] == 5
  end
end

