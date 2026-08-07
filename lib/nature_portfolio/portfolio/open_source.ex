defmodule NaturePortfolio.Portfolio.OpenSource do
  @packages [
    %{
      name: "nature_whistle",
      description:
        "Telemetry-powered monitoring and alerting for production Elixir applications.",
      status: "Published",
      actions: [
        %{
          label: "Hex.pm",
          url: "https://hex.pm/packages/nature_whistle",
          primary: true
        },
        %{
          label: "GitHub",
          url: "https://github.com/andrewinsoul/nature_whistle",
          primary: false
        }
      ]
    },
    %{
      name: "NatureUI",
      description: "Offline-aware Phoenix LiveView component library.",
      status: "Published",
      actions: [
        %{
          label: "GitHub",
          url: "#",
          primary: true
        }
      ]
    }
  ]

  def all, do: @packages
end
