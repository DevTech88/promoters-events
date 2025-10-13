# frozen_string_literal: true

FactoryBot.define do
  factory :quote do
    association :event

    price { 0.0 }
  end
end
