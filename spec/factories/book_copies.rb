FactoryBot.define do
  factory :book_copy do
    association :book 

    sequence(:barcode) {|n| "BC-#{n}"}

    copy_status {"available"}
  end
end