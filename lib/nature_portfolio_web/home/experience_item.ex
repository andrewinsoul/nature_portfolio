defmodule NaturePortfolioWeb.ExperienceItem do
  use Phoenix.Component

  attr :experience, :map, required: true

  def experience_item(assigns) do
    ~H"""
    <article class="grid gap-8 border-b border-border py-10 lg:grid-cols-12">
      <div class="lg:col-span-2">
        <p class="text-sm font-semibold tracking-widest text-accent">
          {@experience.year}
        </p>
      </div>

      <div class="lg:col-span-10">
        <h3 class="text-2xl font-semibold">
          {@experience.role}
        </h3>

        <p class="mt-1 text-white/70">
          {@experience.company}
        </p>

        <p class="mt-6 max-w-3xl leading-8 text-muted">
          {@experience.description}
        </p>
      </div>
    </article>
    """
  end
end
