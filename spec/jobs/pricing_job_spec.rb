# frozen_string_literal: true

require "rails_helper"

RSpec.describe PricingJob, type: :job do
  include ActiveJob::TestHelper

  let(:promoter) { create(:promoter) }
  let(:event) { create(:event, promoter: promoter) }
  let(:quote) { create(:quote, event: event, price: 0) }

  before do
    event.reload
    allow(PricingService).to receive(:new).with(event).and_return(double(calculate: 150.0))
    allow(Turbo::StreamsChannel).to receive(:broadcast_replace_to)
  end

  describe "#perform" do
    it "updates the quote price and broadcasts via Turbo Streams" do
      job = described_class.new

      expect {
        job.perform(event.id)
      }.to change { event.reload.quote.price }.from(125.0).to(150.0)

      expect(Turbo::StreamsChannel).to have_received(:broadcast_replace_to).with(
        promoter,
        target: "quote_#{event.reload.quote.id}",
        partial: "quotes/partials/price",
        locals: { quote: event.reload.quote }
      )
    end

    it "handles missing records gracefully" do
      expect(Rails.logger).to receive(:error).with(/PricingJob failed:/)

      described_class.new.perform(-999)
    end

    it "handles unexpected errors gracefully" do
      allow(Event).to receive(:find).and_raise(StandardError.new("unknown error"))
      expect(Rails.logger).to receive(:error).with(/PricingJob encountered an error: unknown error/)

      described_class.new.perform(event.id)
    end
  end

  describe "Sidekiq queue" do
    it "enqueues in the pricing queue" do
      expect(described_class.get_sidekiq_options["queue"]).to eq(:pricing)
    end
  end
end
