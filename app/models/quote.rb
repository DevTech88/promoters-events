# frozen_string_literal: true

class Quote < ApplicationRecord
  BASE_MUPLTIPLIER = 1.25

  belongs_to :event

  def self.base_price(estimate)
    estimate * BASE_MUPLTIPLIER
  end
end
