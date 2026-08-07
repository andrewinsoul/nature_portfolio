defmodule NaturePortfolio.Portfolio.Experience do
  @experience [
    %{
      year: "2026",
      company: "Sigma Logic",
      role: "Senior Elixir Engineer",
      description: """
      Building resilient backend systems using Elixir,
      Phoenix, OTP and PostgreSQL.
      """
    },
    %{
      year: "2023",
      company: "Insurance Platform",
      role: "Full-stack Engineer / Team Lead",
      description: """
      Led the architecture for a multi-tenant
      insurance platform using the PERN stack.
      """
    },
    %{
      year: "2021",
      company: "Andela",
      role: "Frontend Engineer",
      description: """
      Built modern web applications and collaborated
      with distributed engineering teams.
      """
    }
  ]

  def all, do: @experience
end
