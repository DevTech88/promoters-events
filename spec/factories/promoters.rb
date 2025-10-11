# frozen_string_literal: true

FactoryBot.define do
  factory :promoter do
    first_name { "John" }
    last_name  { "Doe" }
    email      { "john.doe@example.com" }
  end
end
