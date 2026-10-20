defmodule NaturePortfolioWeb.HomeLive do
  use NaturePortfolioWeb, :live_view

  alias NaturePortfolio.Portfolio.{
    Projects,
    Articles,
    Experience,
    OpenSource,
    Contact
  }

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:menu_open, false)
     |> assign(
       featured_project: Projects.featured(),
       open_source_projects: Projects.open_source(),
       independent_projects: Projects.independent(),
       commercial_projects: Projects.commercial(),
       articles: Articles.featured(),
       experience: Experience.all(),
       open_source: OpenSource.all(),
       contact_links: Contact.all()
     )}
  end

  @impl true
  def handle_event("open-menu", _, socket) do
    {:noreply, assign(socket, :menu_open, true)}
  end

  @impl true
  def handle_event("close-menu", _, socket) do
    {:noreply, assign(socket, :menu_open, false)}
  end
end
