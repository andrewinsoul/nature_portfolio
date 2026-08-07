defmodule NaturePortfolio.BeamCluster do
  @moduledoc """
  Defines the topology for the ambient BEAM cluster displayed
  throughout the portfolio.

  The topology is represented as a graph consisting of nodes
  and edges. Multiple renderers (SVG, Nature World, Canvas, etc.)
  can consume this data.
  """

  @nodes [
    %{id: 1, x: 160, y: 120},
    %{id: 2, x: 340, y: 90},
    %{id: 3, x: 560, y: 130},
    %{id: 4, x: 770, y: 110},
    %{id: 5, x: 220, y: 310},
    %{id: 6, x: 420, y: 340},
    %{id: 7, x: 650, y: 310},
    %{id: 8, x: 850, y: 320},
    %{id: 9, x: 520, y: 540}
  ]

  @edges [
    {1, 2},
    {2, 3},
    {3, 4},
    {1, 5},
    {2, 6},
    {3, 7},
    {4, 8},
    {5, 6},
    {6, 7},
    {7, 8},
    {6, 9},
    {7, 9}
  ]

  def nodes, do: @nodes

  def edges, do: @edges
end
