# frozen_string_literal: true

require "rails_helper"

RSpec.describe Quote, type: :model do
  describe 'associations' do
    it { should belong_to(:event) }
  end

  describe ".base_price" do
    it "calculates the base price correctly" do
      estimate = 1000
      expected_price = estimate * Quote::BASE_MULTIPLIER
      expect(Quote.base_price(estimate)).to eq(expected_price)
    end
  end
end
