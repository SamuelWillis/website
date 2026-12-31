defmodule SamuelWillis.MixProject do
  use Mix.Project

  def project do
    [
      app: :samuel_willis,
      version: "0.1.0",
      elixir: "~> 1.20.5",
      elixirc_paths: elixirc_paths(Mix.env()),
      start_permanent: Mix.env() == :prod,
      aliases: aliases(),
      deps: deps(),
      compilers: [:phoenix_live_view] ++ Mix.compilers(),
      listeners: listeners(),
      dialyzer: [
        plt_add_deps: :apps_tree,
        plt_add_apps: [:mix, :ex_unit],
        ignore_warnings: ".dialyzer_ignore.exs"
      ],
      consolidate_protocols: Mix.env() != :dev
    ]
  end

  # Configuration for the OTP application.
  #
  # Type `mix help compile.app` for more information.
  def application do
    [
      mod: {SamuelWillis.Application, []},
      extra_applications: [:logger, :runtime_tools]
    ]
  end

  defp listeners do
    if dependabot?() do
      []
    else
      [Phoenix.CodeReloader]
    end
  end

  defp dependabot? do
    Enum.any?(System.get_env(), fn {key, _value} -> String.starts_with?(key, "DEPENDABOT") end)
  end

  # Specifies which paths to compile per environment.
  defp elixirc_paths(:test), do: ["lib", "test/support"]
  defp elixirc_paths(_), do: ["lib"]

  # Specifies your project dependencies.
  #
  # Type `mix help deps` for examples and options.
  defp deps do
    [
      {:ash_postgres, "~> 2.0"},
      {:sourceror, "~> 1.8", only: [:dev, :test]},
      {:ash, "~> 3.0"},
      {:bandit, "~> 1.5"},
      {:credo, "~> 1.7", only: [:dev, :test], runtime: false},
      {:daisyui,
       github: "saadeghi/daisyui",
       tag: "v5.8.3",
       sparse: "packages/bundle",
       app: false,
       compile: false,
       depth: 1},
      {:dialyxir, "~> 1.3", only: [:dev, :test], runtime: false},
      {:dns_cluster, "~> 0.3.0"},
      {:ecto_sql, "~> 3.10"},
      {:esbuild, "~> 0.7", runtime: Mix.env() == :dev},
      {:ex_check, "~> 0.17.0", only: [:dev, :test], runtime: false},
      {:finch, "~> 0.13"},
      {:gettext, "~> 1.0"},
      {:heroicons,
       github: "tailwindlabs/heroicons",
       tag: "v2.2.0",
       sparse: "optimized",
       app: false,
       compile: false,
       depth: 1},
      {:jason, "~> 1.2"},
      {:igniter, "~> 0.7", only: [:dev]},
      {:lazy_html, ">= 0.1.0", only: :test},
      {:makeup_elixir, ">= 0.0.0", runtime: false},
      {:makeup_erlang, ">= 0.0.0", runtime: false},
      {:makeup_html, ">= 0.0.0", runtime: false},
      {:mix_audit, "~> 2.1", only: [:dev, :test], runtime: false},
      {:nimble_publisher, "~> 2.0"},
      {:phoenix, "~> 1.8.18"},
      {:tidewave, "~> 0.9", only: :dev},
      {:phoenix_ecto, "~> 4.4"},
      {:phoenix_html, "~> 4.1"},
      {:phoenix_live_dashboard, "~> 0.9.0"},
      {:phoenix_live_reload, "~> 1.2", only: :dev},
      {:phoenix_live_view, "~> 1.2.1"},
      {:plug_cowboy, "~> 2.5"},
      {:postgrex, ">= 0.0.0"},
      {:req, "~> 0.5"},
      {:swoosh, "~> 1.3"},
      {:tailwind, "~> 0.5.0", runtime: Mix.env() == :dev},
      {:telemetry_metrics, "~> 1.0"},
      {:telemetry_poller, "~> 1.0"}
    ]
  end

  # Aliases are shortcuts or tasks specific to the current project.
  # For example, to install project dependencies and perform other setup tasks, run:
  #
  #     $ mix setup
  #
  # See the documentation for `Mix` for more info on aliases.
  defp aliases do
    [
      setup: ["deps.get", "ash.setup", "assets.setup", "assets.build", "run priv/repo/seeds.exs"],
      "ecto.setup": ["ecto.create", "ecto.migrate", "run priv/repo/seeds.exs"],
      "ecto.reset": ["ecto.drop", "ecto.setup"],
      test: ["ash.setup --quiet", "test"],
      "assets.setup": ["tailwind.install --if-missing", "esbuild.install --if-missing"],
      "assets.build": ["compile", "tailwind samuel_willis", "esbuild samuel_willis"],
      "assets.deploy": [
        "tailwind samuel_willis --minify",
        "esbuild samuel_willis --minify",
        "phx.digest"
      ],
      precommit: ["compile --warnings-as-errors", "deps.unlock --unused", "format", "test"]
    ]
  end
end
