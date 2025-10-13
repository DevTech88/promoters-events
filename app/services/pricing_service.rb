# frozen_string_literal: true

class PricingService
  attr_reader :event

  def initialize(event)
    @event = event
  end

  def calculate
    attendance_estimate = @event.attendance_estimate
    price = attendance_estimate * 2.0 if attendance_estimate > 2000 # Rule 1: High Attendance Surcharge
    price ||= Quote.base_price(attendance_estimate)
    price += 150 if duration_in_days > 3 # Rule 2: Duration Fee
    price
  end

  private

  def duration_in_days
    return 0 unless @event.start_date && @event.end_date

    (@event.end_date - @event.start_date).to_i + 1
  end
end
