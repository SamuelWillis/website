defmodule SamuelWillis.Metrics.Metric do
  @moduledoc """
  A representation of a path's metrics for a given day
  """
  use Ash.Resource,
    domain: SamuelWillis.Metrics,
    data_layer: AshPostgres.DataLayer

  require Ash.Query

  postgres do
    table "metrics"
    repo SamuelWillis.Repo
  end

  actions do
    defaults [:read]

    create :create do
      primary? true
      upsert? true
      upsert_fields []

      accept [:path]
      argument :visits, :integer, default: 1, allow_nil?: false

      change set_attribute(:date, &Date.utc_today/0)
      change set_attribute(:visits, arg(:visits))
      change atomic_update(:visits, expr(visits + ^arg(:visits)))
    end

    action :path_visits, :integer do
      argument :path, :string, allow_nil?: false

      run fn input, _context ->
        path = input.arguments.path

        __MODULE__
        |> Ash.Query.filter(path: path)
        |> Ash.sum(:visits, default: 0)
      end
    end
  end

  attributes do
    attribute :path, :string, allow_nil?: false, primary_key?: true
    attribute :date, :date, allow_nil?: false, primary_key?: true
    attribute :visits, :integer, allow_nil?: false, default: 0
  end
end
