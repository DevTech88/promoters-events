# frozen_string_literal: true

class Quote < ApplicationRecord
  BASE_MULTIPLIER = 1.25
  ESTIMATE_MULTIPLIER = 2.00
  ATTENDANCE_THRESHOLD = 2000
  DURATION_FEE = 150

  belongs_to :event

  def self.base_price(estimate)
    estimate * BASE_MULTIPLIER
  end
end
