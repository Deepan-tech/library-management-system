FactoryBot.define do
  factory :book do
    title {"Ruby on rails"}

    association :author
    association :genre
  end
end