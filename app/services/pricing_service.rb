# frozen_string_literal: true

class PricingService
  attr_reader :event

  def initialize(event)
    @event = event
  end

  def calculate
    attendance_estimate = @event.attendance_estimate
    price = attendance_estimate * Quote::ESTIMATE_MULTIPLIER if attendance_estimate > Quote::ATTENDANCE_THRESHOLD # Rule 1: High Attendance Surcharge
    price ||= Quote.base_price(attendance_estimate)
    price += Quote::DURATION_FEE if duration_in_days > 3 # Rule 2: Duration Fee
    price
  end

  private

  def duration_in_days
    return 0 unless @event.start_date && @event.end_date

    (@event.end_date - @event.start_date).to_i + 1
  end
end
