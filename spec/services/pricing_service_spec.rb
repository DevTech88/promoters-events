# frozen_string_literal: true

require "rails_helper"

RSpec.describe PricingService, type: :service do
  let(:event) { create(:event, attendance_estimate: attendance_estimate, start_date: start_date, end_date: end_date) }
  let(:service) { described_class.new(event) }

  describe "#calculate" do
    subject { service.calculate }

    context "when attendance is below threshold and duration is short" do
      let(:attendance_estimate) { 1000 }
      let(:start_date) { Date.today }
      let(:end_date) { Date.today + 1 }

      it "returns a quote base price" do
        expect(subject).to eq(attendance_estimate * Quote::BASE_MULTIPLIER)
      end
    end

    context "when attendance exceeds threshold" do
      let(:attendance_estimate) { 3000 }
      let(:start_date) { Date.today }
      let(:end_date) { Date.today + 1 }

      it "calculates price based on attendance" do
        expected_price = attendance_estimate * Quote::ESTIMATE_MULTIPLIER
        expect(subject).to eq(expected_price)
      end
    end

    context "when event duration exceeds 3 days" do
      let(:attendance_estimate) { 1000 }
      let(:start_date) { Date.today }
      let(:end_date) { Date.today + 4 }

      it "adds duration fee to the price" do
        expected_price = (attendance_estimate * Quote::BASE_MULTIPLIER) + Quote::DURATION_FEE
        expect(subject).to eq(expected_price)
      end
    end

    context "when both attendance and duration conditions are met" do
      let(:attendance_estimate) { 3000 }
      let(:start_date) { Date.today }
      let(:end_date) { Date.today + 5 }

      it "calculates total price based on both rules" do
        expected_price = (attendance_estimate * Quote::ESTIMATE_MULTIPLIER) + Quote::DURATION_FEE
        expect(subject).to eq(expected_price)
      end
    end
  end
end
