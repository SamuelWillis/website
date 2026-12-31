defmodule SamuelWillis.Habits.Completion do
  use Ash.Resource,
    domain: SamuelWillis.Habits,
    data_layer: AshPostgres.DataLayer

  postgres do
    table "completions"
    repo SamuelWillis.Repo
  end

  actions do
    defaults [:read]

    create :create do
      primary? true
      public? false
      change set_attribute(:completed_at, &Date.utc_today/0)
    end
  end

  attributes do
    uuid_primary_key :id

    attribute :completed_at, :date do
      allow_nil? false
      public? true
    end
    timestamps()
  end

  relationships do
    belongs_to :habit, SamuelWillis.Habits.Habit
  end

  identities do
    identity :unique_completed_at, [:habit_id, :completed_at],
      eager_check?: true,
      message: "Habit already completed today"
  end
end
