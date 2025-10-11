# frozen_string_literal: true

require "securerandom"

class Event < ApplicationRecord
  belongs_to :promoter

  has_one :quote, dependent: :destroy

  before_create :generate_token

  def create_quote!
    Quote.create!(event: self, price: Quote.base_price(attendance_estimate))
  end

  private

  def generate_token
    self.token = SecureRandom.hex(4) if token.blank?
  end
end
