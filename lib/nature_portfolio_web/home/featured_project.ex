defmodule NaturePortfolioWeb.FeaturedProject do
  use Phoenix.Component

  import NaturePortfolioWeb.NatureWorld.Preview

  attr :project, :map, required: true

  def featured_project(assigns) do
    ~H"""
    <article class="
      mt-20
      overflow-hidden
      rounded-3xl
      border
      border-border
      bg-surface
    ">
      <div class="grid lg:grid-cols-12">
        <div class="
          flex
          min-h-[420px]
          items-center
          justify-center
          border-b
          border-border
          bg-zinc-900
          lg:col-span-7
          lg:border-b-0
          lg:border-r
        ">
          <.preview />
        </div>

        <div class="flex flex-col justify-center p-10 lg:col-span-5">
          <span class="text-sm text-accent">
            {@project.status}
          </span>

          <h3 class="mt-5 text-4xl font-bold tracking-tight">
            {@project.title}
          </h3>

          <p class="mt-3 text-lg font-medium text-white/80">
            {@project.headline}
          </p>

          <p class="mt-8 leading-8 text-muted">
            {@project.description}
          </p>

          <div class="mt-10 flex flex-wrap gap-2">
            <%= for technology <- @project.technologies do %>
              <span class="
                rounded-full
                border
                border-border
                px-3
                py-1
                text-sm
              ">
                {technology}
              </span>
            <% end %>
          </div>

          <div class="mt-10 flex flex-wrap gap-4">
            <%= for action <- @project.actions do %>
              <a
                href={action.url}
                class={[
                  "inline-flex items-center rounded-full px-5 py-2 text-sm font-medium transition-all",
                  if(action.primary,
                    do: "bg-accent text-black hover:opacity-90",
                    else: "border border-border text-white hover:border-white/30"
                  )
                ]}
              >
                {action.label}
              </a>
            <% end %>
          </div>
        </div>
      </div>
    </article>
    """
  end
end
