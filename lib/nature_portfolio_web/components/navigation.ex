defmodule NaturePortfolioWeb.Navigation do
  use Phoenix.Component
  import NaturePortfolioWeb.UI

  @sections [
    {"Work", "#projects"},
    {"Experience", "#experience"},
    {"Writing", "#writing"},
    {"Open Source", "#open-source"},
    {"Contact", "#contact"}
  ]

  attr :menu_open, :boolean, required: true

  def navigation(assigns) do
    assigns = assign(assigns, :sections, @sections)

    ~H"""
    <header class="
      sticky
      top-0
      z-50
      border-b
      border-border/50
      bg-background/80
      backdrop-blur-xl
    ">
      <.container>
        <nav class="flex h-20 items-center justify-between">
          <a
            href="#"
            class="text-lg font-semibold tracking-tight"
          >
            Andrew (Nature) Okoye
          </a>

          <div class="hidden items-center gap-10 md:flex">
            <%= for {title, href} <- @sections do %>
              <a
                href={href}
                class="
                  text-sm
                  text-muted
                  transition-colors
                  hover:text-white
                "
              >
                {title}
              </a>
            <% end %>
          </div>

          <button
            type="button"
            class="
              flex
              h-10
              w-10
              items-center
              justify-center
              rounded-lg
              border
              border-border
              text-xl
              transition-colors
              hover:border-white/30
              md:hidden
              "
            phx-click="open-menu"
          >
            ☰
          </button>

          <div class="hidden items-center gap-4 md:flex">
            <a href="https://github.com/andrewinsoul">
              GitHub
            </a>

            <a href="https://www.linkedin.com/in/andrew-okoye-281261132/">
              LinkedIn
            </a>
          </div>
        </nav>
      </.container>
    </header>
    <%= if @menu_open do %>
      <div class="
      fixed
      inset-0
      z-[100]
      bg-background
      md:hidden
    ">
        <div class="flex h-full flex-col px-8 py-8">

    <!-- Header -->

          <div class="flex items-center justify-between">
            <span class="text-lg font-semibold">
              Andrew (Nature) Okoye
            </span>

            <button
              type="button"
              phx-click="close-menu"
              class="
            flex
            h-10
            w-10
            items-center
            justify-center
            rounded-lg
            border
            border-border
          "
            >
              ✕
            </button>
          </div>

    <!-- Navigation -->

          <nav class="mt-16 flex flex-col gap-8">
            <%= for {title, href} <- @sections do %>
              <a
                href={href}
                phx-click="close-menu"
                class="
              text-4xl
              font-semibold
              tracking-tight
            "
              >
                {title}
              </a>
            <% end %>
          </nav>

    <!-- Footer -->

          <div class="mt-auto border-t border-border pt-8">
            <div class="flex flex-col gap-4 text-sm">
              <a href="https://github.com/andrewinsoul">
                GitHub
              </a>

              <a href="https://linkedin.com">
                LinkedIn
              </a>

              <a href="https://medium.com">
                Medium
              </a>
            </div>
          </div>
        </div>
      </div>
    <% end %>
    """
  end
end
