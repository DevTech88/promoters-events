# frozen_string_literal: true

FactoryBot.define do
  factory :event do
    association :promoter

    name { "Sample Event" }
    start_date { "2023-01-01" }
    end_date { "2023-01-02".to_date + 1.days }
    attendance_estimate { 100 }

    after(:create) do |event|
      event.create_quote!
    end
  end
end
