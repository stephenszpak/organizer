defmodule WorkOS.Focus do
  alias WorkOS.Focus.FocusBlock

  def sample_task do
    %{title: "Focus on top-priority task"}
  end

  def create_focus_blocks(plan, opts \\ []) do
    dry_run = Keyword.get(opts, :dry_run, true)
    blocks = Enum.map(plan[:blocks] || [], fn b -> Map.put(b, :id, System.unique_integer([:positive])) end)
    if dry_run, do: {:ok, blocks}, else: {:ok, Enum.map(blocks, &struct(FocusBlock, &1))}
  end
end

