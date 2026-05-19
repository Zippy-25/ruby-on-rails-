FactoryBot.define do
  factory :user do
    email { Faker::Internet.unique.email }
    firstname { Faker::Name.first_name }
    lastname { Faker::Name.last_name }
    password { "password123" }
    password_confirmation { "password123" }
    role { "customer" }

    trait :admin do
      role { "admin" }
    end
  end
end