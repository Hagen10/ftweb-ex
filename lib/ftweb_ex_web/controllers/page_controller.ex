defmodule FtwebExWeb.PageController do
  use FtwebExWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
