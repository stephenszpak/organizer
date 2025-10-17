defmodule WorkOS.Repo do
  use Ecto.Repo,
    otp_app: :work_os,
    adapter: Ecto.Adapters.Postgres
end

