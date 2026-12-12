FactoryBot.define do
  factory :book do
    # title {"Ruby on rails"}
    sequence(:title) {|n| "Ruby book #{n}"}

    association :author
    association :genre

    trait :with_custom_title do
      title {"Clean code"}
    end

    trait :with_isbn do
      isbn {"9780132350884"}
    end
  end
end