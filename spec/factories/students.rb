FactoryBot.define do
  factory :student do
    username {"deepan"}
    sequence(:email) { |n| "student#{n}@example.com" }
    mobile {"9865489216"}
    password {"Password123!"}

    association :department
  end
end