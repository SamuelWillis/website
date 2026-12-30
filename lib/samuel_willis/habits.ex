defmodule SamuelWillis.Habits do
  use Ash.Domain

  resources do
    resource SamuelWillis.Habits.Habit
  end
end
