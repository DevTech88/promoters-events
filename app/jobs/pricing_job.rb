# frozen_string_literal: true

class PricingJob
  include Sidekiq::Job

  sidekiq_options queue: :pricing

  def perform(event_id)
    event = Event.find(event_id)
    price = PricingService.new(event).calculate
    event.quote.update!(price: price)
    # Re-broadcast updated quote to clients via Turbo Streams
    broadcast_quote_update(event.quote)
  rescue ActiveRecord::RecordNotFound => e
    Rails.logger.error("PricingJob failed: #{e.message}")
  rescue StandardError => e
    Rails.logger.error("PricingJob encountered an error: #{e.message}")
  end

  private

  def broadcast_quote_update(quote)
    Turbo::StreamsChannel.broadcast_replace_to(
      quote.event.promoter,
      target: "quote_#{quote.event.id}",
      partial: "quotes/partials/price",
      locals: { quote: quote, event: quote.event }
    )
  end
end
