defmodule WorkOS.Jobs.RefreshDocs do
  use Oban.Worker, queue: :ingestion
  @impl true
  def perform(_args, _job), do: :ok
end

