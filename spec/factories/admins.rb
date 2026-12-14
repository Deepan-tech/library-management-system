FactoryBot.define do
  factory :admin do
    admin_name {"Library admin"}
    username {"admin"}
    # sequence(:email) {"|n| admin#{n}@example.com"}
    email {"admin@example.com"}
    password {"Admin@123"}
  end
end
