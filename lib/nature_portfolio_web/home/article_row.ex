defmodule NaturePortfolioWeb.ArticleRow do
  use Phoenix.Component

  attr :article, :map, required: true

  def article_row(assigns) do
    ~H"""
    <a
      href={@article.url}
      target="_blank"
      rel="noopener noreferrer"
      class="
        group
        flex
        items-center
        justify-between
        border-b
        border-border
        py-8
        transition-colors
        hover:border-white/20
      "
    >
      <div>
        <h3 class="text-2xl font-semibold transition-colors group-hover:text-accent">
          {@article.title}
        </h3>

        <p class="mt-2 text-sm text-muted">
          {@article.publication} • {@article.read_time}
        </p>
      </div>

      <span class="text-accent transition-transform group-hover:translate-x-1">
        →
      </span>
    </a>
    """
  end
end
