# frozen_string_literal: true

require "rails_helper"

RSpec.describe Event, type: :model do
  subject { build(:event) }

  describe "associations" do
    it { is_expected.to belong_to(:promoter) }
    it { is_expected.to have_one(:quote).dependent(:destroy) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:name) }
    it { is_expected.to validate_presence_of(:start_date) }
    it { is_expected.to validate_presence_of(:end_date) }
    it { is_expected.to validate_presence_of(:attendance_estimate) }

    describe "valid date range" do
      it "is valid when end_date is after start_date" do
        event = build(:event, start_date: Date.today, end_date: Date.today + 1.day)
        expect(event).to be_valid
      end

      # it "is not valid when end_date is before start_date" do
      #   event = build(:event, start_date: Date.today, end_date: Date.today - 1.day)
      #   expect(event).not_to be_valid
      #   expect(event.errors[:end_date]).to include("must be after the start date")
      # end
    end
  end

  describe "callbacks" do
    it "generates a token before creation" do
      event = create(:event, token: nil)
      expect(event.token).not_to be_nil
      expect(event.token.length).to eq(8) # 4 bytes in hex
    end

    it "does not overwrite an existing token" do
      event = create(:event, token: "existingtoken")
      expect(event.token).to eq("existingtoken")
    end
  end

  describe "#create_quote!" do
    it "creates a quote associated with the event" do
      event = create(:event)
      expect(event.quote).to be_present
      expect(event.quote.price).to eq(Quote.base_price(event.attendance_estimate))
    end
  end
end
