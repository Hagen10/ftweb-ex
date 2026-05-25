defmodule FtwebEx.Repo do
  use Ecto.Repo,
    otp_app: :ftweb_ex,
    adapter: Ecto.Adapters.Postgres
end
