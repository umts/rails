# frozen_string_literal: true

FactoryBot.define do
  factory :user do
    sequence(:entra_uid)
    entra_upn { unique_email }
    first_name { Faker::Name.first_name }
    last_name { Faker::Name.last_name }
    email { unique_email }

    transient do
      unique_email { Faker::Internet.unique.email }
    end
  end
end
