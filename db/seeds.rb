# frozen_string_literal: true

# Create default Promoters
promoter = Promoter.find_or_create_by!(email: "promoter1@example.com") do |promoter|
  promoter.first_name = "Alice"
  promoter.last_name = "Smith"
end

# Create default event for the first promoter if none exist
if promoter.events.empty?
  promoter.events.create!(
    name: "Sample Event 1",
    start_date: Date.today + 10,
    end_date: Date.today + 12,
    attendance_estimate: 1500
  )

  # Create a quote for the event
  event = promoter.events.last
  event.create_quote!(price: PricingService.new(event).calculate)
end
puts "Seeded default promoter, event, quote."
