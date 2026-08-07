defmodule NaturePortfolioWeb.UI do
  @moduledoc """
  Design system primitives for Nature Portfolio.
  """

  use Phoenix.Component

  # @beam_nodes [
  #   %{id: 1, x: 8, y: 12},
  #   %{id: 2, x: 18, y: 32},
  #   %{id: 3, x: 30, y: 18},
  #   %{id: 4, x: 42, y: 44},
  #   %{id: 5, x: 56, y: 14},
  #   %{id: 6, x: 70, y: 28},
  #   %{id: 7, x: 84, y: 18},
  #   %{id: 8, x: 12, y: 66},
  #   %{id: 9, x: 28, y: 78},
  #   %{id: 10, x: 48, y: 68},
  #   %{id: 11, x: 66, y: 82},
  #   %{id: 12, x: 86, y: 72}
  # ]

  attr :class, :string, default: nil
  slot :inner_block, required: true

  def container(assigns) do
    ~H"""
    <div class={["mx-auto w-full max-w-7xl px-6 lg:px-8", @class]}>
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr :id, :string, default: nil
  attr :class, :string, default: nil

  slot :inner_block, required: true

  def section(assigns) do
    ~H"""
    <section id={@id} class={["py-24 lg:py-32", @class]}>
      <.container>
        {render_slot(@inner_block)}
      </.container>
    </section>
    """
  end

  attr :eyebrow, :string, default: nil
  attr :title, :string, required: true
  attr :class, :string, default: nil

  slot :inner_block

  def heading(assigns) do
    ~H"""
    <div class={["max-w-3xl", @class]}>
      <%= if @eyebrow do %>
        <p class="mb-3 text-sm font-semibold uppercase tracking-[0.2em] text-accent">
          {@eyebrow}
        </p>
      <% end %>

      <h2 class="text-4xl font-bold tracking-tight lg:text-5xl">
        {@title}
      </h2>

      <%= if @inner_block != [] do %>
        <div class="mt-6 text-lg leading-8 text-muted">
          {render_slot(@inner_block)}
        </div>
      <% end %>
    </div>
    """
  end

  attr :class, :string, default: nil

  slot :header
  slot :inner_block
  slot :footer

  def card(assigns) do
    ~H"""
    <article class={[
      "group rounded-3xl border border-border bg-surface p-8 transition-all duration-300",
      "hover:-translate-y-1 hover:border-white/15",
      @class
    ]}>
      <%= if @header != [] do %>
        <header>
          {render_slot(@header)}
        </header>
      <% end %>

      {render_slot(@inner_block)}

      <%= if @footer != [] do %>
        <footer class="mt-8">
          {render_slot(@footer)}
        </footer>
      <% end %>
    </article>
    """
  end
end
