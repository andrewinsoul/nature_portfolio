defmodule NaturePortfolioWeb.ContactLink do
  use Phoenix.Component

  attr :link, :map, required: true

  def contact_link(assigns) do
    ~H"""
    <a
      href={@link.url}
      target="_blank"
      rel="noopener noreferrer"
      class="
        group
        flex
        items-center
        justify-between
        border-b
        border-border
        py-6
        transition-colors
        hover:border-white/20
      "
    >
      <span class="text-lg font-medium">
        <%= @link.label %>
      </span>

      <span class="text-muted group-hover:text-white transition-colors">
        <%= @link.value %>
      </span>
    </a>
    """
  end
end
