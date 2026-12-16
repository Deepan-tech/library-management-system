FactoryBot.define do
  factory :status do
    association :student
    association :book_copy

    barrowed_at {Date.current}
    due_at {14.day.from_now.to_date}
    return_at {nil}
  end
end