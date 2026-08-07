defmodule NaturePortfolioWeb.ProjectTile do
  use Phoenix.Component

  attr :project, :map, required: true

  def project_tile(assigns) do
    ~H"""
    <article class="
      group
      rounded-3xl
      border border-border
      bg-surface
      p-8
      transition-all
      duration-300
      hover:-translate-y-1
      hover:border-white/15
      hover:bg-white/[0.02]
    ">
      <span class="text-xs font-medium uppercase tracking-[0.2em] text-accent">
        {@project.status}
      </span>

      <h3 class="mt-4 text-2xl font-semibold">
        {@project.title}
      </h3>

      <p class="mt-2 text-lg text-white/70">
        {@project.headline}
      </p>

      <p class="mt-6 leading-7 text-muted">
        {@project.description}
      </p>

      <div class="mt-8 flex flex-wrap gap-2">
        <%= for tech <- @project.technologies do %>
          <span class="rounded-full border border-border px-3 py-1 text-xs">
            {tech}
          </span>
        <% end %>
      </div>

      <%= if Map.get(@project, :actions, []) != [] do %>
        <div class="mt-8 flex flex-wrap gap-3">
          <%= for action <- Map.get(@project, :actions, []) do %>
            <a
              href={action.url}
              target="_blank"
              rel="noopener noreferrer"
              class={[
                "inline-flex items-center rounded-full px-4 py-2 text-sm font-medium transition-all duration-200",
                if(action.primary,
                  do: "bg-accent text-black hover:opacity-90",
                  else: "border border-border text-white hover:border-white/30 hover:bg-white/[0.03]"
                )
              ]}
            >
              {action.label}

              <%= if action.primary do %>
                <span class="ml-2 transition-transform group-hover:translate-x-1">
                  →
                </span>
              <% end %>
            </a>
          <% end %>
        </div>
      <% end %>
    </article>
    """
  end
end
