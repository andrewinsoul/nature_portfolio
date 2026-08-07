defmodule NaturePortfolio.Portfolio.Articles do
  @articles [
    %{
      title: "Writing Elixir Code to Optimise Compile Time",
      publication: "Medium",
      read_time: "14 min read",
      url: "https://medium.com/beyond-localhost/writing-elixir-code-to-optimise-compile-build-time-99b8b0a88d69",
      featured: true
    },
    %{
      title: "Understanding Processes: The foundation of OTP & Elixir",
      publication: "Medium",
      read_time: "17 min read",
      url: "https://medium.com/beyond-localhost/understanding-processes-the-foundation-of-otp-elixir-95a59c20ac17",
      featured: true
    },
    %{
      title: "Metaprogramming in Elixir: Macros",
      publication: "Medium",
      read_time: "12 min read",
      url: "https://medium.com/@nature.exs/metaprogramming-in-elixir-macro-b46893a35661",
      featured: true
    }
  ]

  def featured, do: @articles
end
