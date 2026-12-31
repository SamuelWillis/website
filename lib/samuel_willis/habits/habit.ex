defmodule SamuelWillis.Habits.Habit do
  # This turns this module into a resource
  use Ash.Resource, domain: SamuelWillis.Habits, data_layer: AshPostgres.DataLayer

  postgres do
    table "habits"
    repo SamuelWillis.Repo
  end

  actions do
    defaults [:read]

    create :create do
      accept [:title]

      validate attributes_present(:title)
      validate byte_size(:title, min: 3, max: 20)
    end

    update :update do
      accept [:title]

      validate attributes_present(:title)
      validate byte_size(:title, min: 3, max: 20)
    end

    update :add_completion do
      require_atomic? false

      change fn changeset, _context ->
        Ash.Changeset.manage_relationship(changeset, :completions, %{}, type: :create)
      end
    end
  end

  attributes do
    uuid_primary_key :id

    attribute :title, :string do
      allow_nil? false
      public? true
    end

    timestamps()
  end

  relationships do
    has_many :completions, SamuelWillis.Habits.Completion
  end
end
