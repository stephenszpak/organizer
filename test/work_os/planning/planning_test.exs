defmodule WorkOS.PlanningTest do
  use ExUnit.Case, async: true
  alias WorkOS.Planning

  test "propose_week_plan returns blocks" do
    plan = Planning.propose_week_plan(%{}, %{}, [])
    assert is_map(plan)
    assert length(plan.blocks) > 0
  end
end

