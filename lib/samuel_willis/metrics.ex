defmodule SamuelWillis.Metrics do
  @moduledoc """
  A minimal webpage metrics engine
  """
  use Ash.Domain
  alias SamuelWillis.Metrics.Supervisor

  defdelegate track_metrics(path), to: Supervisor, as: :track_metrics

  resources do
    resource SamuelWillis.Metrics.Metric do
      define :get_path_visits, action: :path_visits, args: [:path], functions: [:action!]
      define :upsert, action: :create, args: [:path, {:optional, :visits}], functions: [:action!]
    end
  end
end
