FactoryBot.define do
  factory :order do
    association :user
    address { Faker::Address.full_address }
    status { "pending" }
  end
end
