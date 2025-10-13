# frozen_string_literal: true

class PricingService
  attr_reader :event

  def initialize(event)
    @event = event
  end

  def calculate
    price = 0
    estimate = @event.attendance_estimate

    # Rule 1: Base on attendance
    price = if @event.attendance_estimate.present? && estimate.to_i > Quote::ATTENDANCE_THRESHOLD
      estimate.to_f * Quote::ESTIMATE_MULTIPLIER
    else
      event.quote&.price
    end

    # Rule 2: Duration fee
    if duration_in_days > 3
      price += Quote::DURATION_FEE
    end

    price
  end

  private

  def duration_in_days
    return 0 unless @event.start_date && @event.end_date

    (@event.end_date - @event.start_date).to_i + 1
  end
end
