defmodule WorkOS.DataCase do
  use ExUnit.CaseTemplate

  using do
    quote do
      alias WorkOS.Repo
      import Ecto
      import Ecto.Changeset
      import Ecto.Query
    end
  end

  setup tags do
    :ok = Ecto.Adapters.SQL.Sandbox.checkout(WorkOS.Repo)
    unless tags[:async], do: Ecto.Adapters.SQL.Sandbox.mode(WorkOS.Repo, {:shared, self()})
    :ok
  end
end

