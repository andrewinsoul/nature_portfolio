defmodule NaturePortfolio.Portfolio.Contact do
  @links [
    %{
      label: "Email",
      value: "andrewinsoul@gmail.com",
      url: "mailto:andrewinsoul@gmail.com"
    },
    %{
      label: "LinkedIn",
      value: "Andrew (Nature) Okoye",
      url: "https://www.linkedin.com/in/andrew-okoye-281261132/"
    },
    %{
      label: "GitHub",
      value: "@andrewinsoul",
      url: "https://github.com/andrewinsoul"
    },
    %{
      label: "Medium",
      value: "@nature.exs",
      url: "https://medium.com/@nature.exs"
    },
    %{
      label: "Resume",
      value: "Download PDF",
      url: "/resume/Andrew_Nature_Okoye_Resume.pdf"
    }
  ]

  def all, do: @links
end
