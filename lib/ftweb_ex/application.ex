defmodule FtwebEx.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      FtwebExWeb.Telemetry,
      FtwebEx.Repo,
      {DNSCluster, query: Application.get_env(:ftweb_ex, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: FtwebEx.PubSub},
      # Start a worker by calling: FtwebEx.Worker.start_link(arg)
      # {FtwebEx.Worker, arg},
      # Start to serve requests, typically the last entry
      FtwebExWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: FtwebEx.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    FtwebExWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
