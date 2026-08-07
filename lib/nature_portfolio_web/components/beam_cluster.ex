defmodule NaturePortfolioWeb.BeamCluster do
  use Phoenix.Component

  alias NaturePortfolio.BeamCluster, as: Graph

  def cluster(assigns) do
    assigns =
      assigns
      |> assign(:nodes, Graph.nodes())
      |> assign(:edges, Graph.edges())
      |> assign(:lookup, Map.new(Graph.nodes(), &{&1.id, &1}))

    ~H"""
    <div
      aria-hidden="true"
      class="pointer-events-none absolute inset-0 overflow-hidden"
    >
      <svg
        class="h-full w-full opacity-20"
        viewBox="0 0 1000 700"
        preserveAspectRatio="xMidYMid slice"
      >
        <g class="beam-links">
          <%= for {from, to} <- @edges do %>
            <% start = @lookup[from] %>
            <% finish = @lookup[to] %>

            <line
              x1={start.x}
              y1={start.y}
              x2={finish.x}
              y2={finish.y}
            />
          <% end %>
        </g>

        <g class="beam-nodes">
          <%= for node <- @nodes do %>
            <circle
              cx={node.x}
              cy={node.y}
              r="5"
            />
          <% end %>
        </g>
      </svg>
    </div>
    """
  end
end
