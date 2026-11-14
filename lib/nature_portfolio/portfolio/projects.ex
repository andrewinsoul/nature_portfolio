defmodule NaturePortfolio.Portfolio.Projects do
  @moduledoc """
  Curated collection of software projects showcased throughout
  Nature Portfolio.
  """

  @projects [
    %{
      slug: "nature-world",
      title: "Nature World",
      category: :featured,
      status: "Interactive Demo",
      headline: "Visualizing concurrency.",
      description: """
      An interactive exploration of Elixir's concurrency model, where
      independent processes exchange messages in a visual runtime.
      """,
      technologies: [
        "Elixir",
        "Phoenix",
        "LiveView",
        "OTP"
      ],
      actions: [
        %{
          label: "Live Demo",
          url: "https://nature-world.fly.dev/",
          primary: true
        },
        %{
          label: "GitHub",
          url: "https://github.com/andrewinsoul/nature_world",
          primary: false
        }
      ]
    },
    %{
      slug: "fgbmfi-connect",
      title: "FGBMFI Connect",
      category: :independent,
      status: "In Development",
      headline: "Building a connected fellowship experience.",
      description: """
      A fellowship platform built as an Elixir umbrella application, with
      a Phoenix-powered API and a Hologram frontend. The project explores
      Elixir-first interactive UI, reusable components, and clear boundaries
      between the web experience and backend services.
      """,
      technologies: [
        "Elixir",
        "Hologram",
        "Phoenix",
        "PostgreSQL",
        "OTP"
      ],
      actions: [
        %{
          label: "Learn More",
          url: "https://fellowship-api.fly.dev",
          primary: true
        },
        %{
          label: "GitHub",
          url: "https://github.com/andrewinsoul/fellowship_project",
          primary: false
        }
      ]
    },
    %{
      slug: "trace-meet",
      title: "TraceMeet",
      category: :independent,
      status: "In Development",
      headline: "Advisor meetings into actionable follow-ups.",
      description: """
      TraceMeet transforms meeting transcripts into structured, evidence-backed decisions, action items, commitments,
      risks, and unresolved questions. Advisors review, edit, approve, and track AI-generated findings,
      turning conversations into auditable client follow-up workflows.
      """,
      technologies: [
        "Elixir",
        "Liveview",
        "Phoenix",
        "PostgreSQL",
        "OTP",
        "Oban",
        "AI Integration"
      ],
      actions: [
        %{
          label: "Learn More",
          url: "https://trace-meet.fly.dev/",
          primary: true
        },
        %{
          label: "GitHub",
          url: "https://github.com/andrewinsoul/trace_meet",
          primary: false
        }
      ]
    },
    %{
      slug: "nature-ui",
      title: "NatureUI",
      category: :open_source,
      status: "In Development",
      headline: "Building resilient LiveView components.",
      description: """
      An open source Phoenix LiveView component library focused on
      resilient user interfaces, thoughtful developer experience,
      and graceful behaviour under changing connection states.
      Currently under development.
      """,
      technologies: [
        "Elixir",
        "Phoenix",
        "LiveView",
        "Tailwind CSS"
      ],
      actions: [
        %{
          label: "Follow Progress",
          url: "https://github.com/andrewinsoul/nature_ui",
          primary: true
        }
      ]
    },
    %{
      slug: "nature-whistle",
      title: "nature_whistle",
      category: :open_source,
      status: "Hex Package",
      headline: "Observability without unnecessary complexity.",
      description: """
      Telemetry-powered monitoring and alerting for Elixir
      applications with support for Slack, Teams and generic
      webhooks.
      """,
      technologies: [
        "Elixir",
        "Telemetry",
        "OTP"
      ],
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
      slug: "devpulse-agent",
      title: "DevPulse CLI Agent",
      category: :open_source,
      status: "In Development",
      headline: "Bringing engineering activity into focus.",
      description: """
      A lightweight CLI agent that runs alongside a developer's local
      repositories, collecting heartbeat data and repository activity
      before securely reporting it to the DevPulse server. Designed to
      provide real-time insight into engineering activity without
      interrupting a developer's workflow.
      """,
      technologies: [
        "Elixir",
        "OTP",
        "Telemetry",
        "CLI"
      ],
      actions: [
        %{
          label: "Learn More",
          url: "https://github.com/andrewinsoul/devpulse_agent/blob/master/README.md",
          primary: true
        },
        %{
          label: "GitHub",
          url: "https://github.com/andrewinsoul/devpulse_agent",
          primary: false
        }
      ]
    },
    %{
      slug: "devpulse",
      title: "DevPulse",
      category: :open_source,
      status: "In Development",
      headline: "Understanding how engineering evolves.",
      description: """
      A developer platform focused on engineering productivity,
      distributed systems, telemetry, and observability for modern
      software teams.
      """,
      technologies: [
        "Elixir",
        "Ash",
        "Phoenix",
        "PostgreSQL"
      ],
      actions: [
        %{
          label: "Learn More",
          url: "#",
          primary: true
        },
        %{
          label: "GitHub",
          url: "https://github.com/yourusername/devpulse",
          primary: false
        }
      ]
    },
    %{
      slug: "insurance-platform",
      title: "Aktuarial Insurance Platform",
      category: :commercial,
      status: "Commercial",
      headline: "Scaling a multi-tenant insurance platform.",
      description: """
      Led the full-stack architecture of a large insurance platform
      built with React, Next.js and Node.js, serving multiple
      insurance providers from a shared platform.
      """,
      technologies: [
        "React",
        "Next.js",
        "Node.js",
        "TypeScript"
      ],
      actions: [
        %{
          label: "Visit Product",
          url: "https://aktuarial.net",
          primary: true
        }
      ]
    },
    %{
      slug: "automedsys-platform",
      title: "Automedsys EHR Platform",
      category: :commercial,
      status: "Commercial",
      headline: "Modern healthcare software for hospitals and clinics.",
      description: """
      As a Senior Frontend Engineer, I helped build an enterprise
      Electronic Health Records (EHR) platform used by hospitals and
      healthcare providers. The platform streamlines patient management,
      clinical workflows, scheduling, and medical record management while
      supporting the day-to-day operations of healthcare professionals.
      """,
      technologies: [
        "Next.js",
        "React",
        "TypeScript",
        ".NET"
      ],
      actions: [
        %{
          label: "Visit Product",
          url: "https://automedsys.net/",
          primary: true
        }
      ]
    },
    %{
      slug: "mycare-platform",
      title: "Automedsys MyCare",
      category: :commercial,
      status: "Commercial",
      headline: "Connecting patients with their healthcare providers.",
      description: """
      As a Senior Frontend Engineer, I helped build MyCare, a patient
      portal and telehealth platform that enables patients to access
      healthcare services online. The platform allows patients to book
      appointments, attend virtual consultations, manage their health
      information, and stay connected with their healthcare providers
      through a secure and intuitive web experience.
      """,
      technologies: [
        "Next.js",
        "React",
        "TypeScript",
        ".NET"
      ],
      actions: [
        %{
          label: "Visit Product",
          url: "https://mycare.automedsys.net/",
          primary: true
        }
      ]
    },
    %{
      slug: "fashion-portfolio",
      title: "Fashion Portfolio",
      category: :commercial,
      status: "Client Project",
      headline: "Minimalism focused on craftsmanship.",
      description: """
      Designed and developed a highly visual portfolio experience
      showcasing bespoke fashion through immersive imagery and
      subtle interactions.
      """,
      technologies: [
        "Phoenix",
        "LiveView",
        "Tailwind CSS"
      ],
      actions: [
        %{
          label: "View Site",
          url: "https://gloire-world.gigalixirapp.com/",
          primary: true
        }
      ]
    }
  ]

  def all, do: @projects

  def featured do
    Enum.find(@projects, &(&1.category == :featured))
  end

  def open_source do
    Enum.filter(@projects, &(&1.category == :open_source))
  end

  def independent do
    Enum.filter(@projects, &(&1.category == :independent))
  end

  def commercial do
    Enum.filter(@projects, &(&1.category == :commercial))
  end

  def by_category(category) do
    Enum.filter(@projects, &(&1.category == category))
  end

  def find!(slug) do
    Enum.find(@projects, &(&1.slug == slug))
  end
end
