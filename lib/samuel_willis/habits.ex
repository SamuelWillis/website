defmodule SamuelWillis.Habits do
  use Ash.Domain

  resources do
    resource SamuelWillis.Habits.Habit
    resource SamuelWillis.Habits.Completion
  end
end
