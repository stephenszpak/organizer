defmodule WorkOS.Jobs.WeeklyDigest do
  use Oban.Worker, queue: :digests
  @impl true
  def perform(_args, _job), do: :ok
end

