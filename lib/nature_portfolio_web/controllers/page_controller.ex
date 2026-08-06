defmodule NaturePortfolioWeb.PageController do
  use NaturePortfolioWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
