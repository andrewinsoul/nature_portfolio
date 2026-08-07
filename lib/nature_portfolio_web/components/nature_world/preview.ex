defmodule NaturePortfolioWeb.NatureWorld.Preview do
  use Phoenix.Component

  def preview(assigns) do
    ~H"""
    <div class="relative h-full w-full overflow-hidden rounded-l-3xl bg-[#131316]">

    <!-- Grid -->

      <div class="absolute inset-0 bg-[radial-gradient(circle_at_center,#1b1b22_1px,transparent_1px)] bg-[size:32px_32px] opacity-40" />

    <!-- Runtime Graph -->

      <svg
        class="absolute inset-0 h-full w-full"
        viewBox="0 0 100 100"
        preserveAspectRatio="none"
      >

    <!-- Connections -->

        <line x1="50" y1="20" x2="25" y2="45" stroke="#14532d" stroke-width="0.4" />

        <line x1="50" y1="20" x2="50" y2="45" stroke="#14532d" stroke-width="0.4" />

        <line x1="50" y1="20" x2="75" y2="45" stroke="#14532d" stroke-width="0.4" />

        <line x1="50" y1="45" x2="35" y2="70" stroke="#14532d" stroke-width="0.4" />

        <line x1="50" y1="45" x2="65" y2="70" stroke="#14532d" stroke-width="0.4" />

    <!-- Supervisor -->

        <circle
          cx="50"
          cy="20"
          r="2.5"
          fill="#a855f7"
        >
          <animate
            attributeName="r"
            values="2.5;3.2;2.5"
            dur="2.8s"
            repeatCount="indefinite"
          />

          <animate
            attributeName="opacity"
            values="1;0.8;1"
            dur="2.8s"
            repeatCount="indefinite"
          />
        </circle>

    <!-- Workers -->

        <circle
          cx="25"
          cy="45"
          r="2"
          fill="#34d399"
        >
          <animate
            attributeName="opacity"
            values="1;0.4;1"
            dur="4.3s"
            begin="0s"
            repeatCount="indefinite"
          />
        </circle>

        <circle
          cx="50"
          cy="45"
          r="2"
          fill="#34d399"
        >
          <animate
            attributeName="opacity"
            values="1;0.4;1"
            dur="4.3s"
            begin="1.0s"
            repeatCount="indefinite"
          />
        </circle>

        <circle
          cx="75"
          cy="45"
          r="2"
          fill="#34d399"
        >
          <animate
            attributeName="opacity"
            values="1;0.4;1"
            dur="4.3s"
            begin="2.3s"
            repeatCount="indefinite"
          />
        </circle>

        <circle
          cx="35"
          cy="70"
          r="2"
          fill="#34d399"
        >
          <animate
            attributeName="opacity"
            values="1;0.4;1"
            dur="4.3s"
            begin="6.8s"
            repeatCount="indefinite"
          />
        </circle>

        <circle
          cx="65"
          cy="70"
          r="2"
          fill="#34d399"
        >
          <animate
            attributeName="opacity"
            values="1;0.4;1"
            dur="4.3s"
            begin="0.6s"
            repeatCount="indefinite"
          />
        </circle>
      </svg>

    <!-- Runtime Status -->

      <div class="absolute bottom-6 left-6 rounded-xl border border-border bg-black/40 px-4 py-3 backdrop-blur">
        <div class="flex items-center gap-2">
          <span class="h-2 w-2 rounded-full bg-emerald-400" />

          <span class="text-xs uppercase tracking-[0.2em] text-emerald-300">
            Runtime Active
          </span>
        </div>
      </div>
    </div>
    """
  end
end
