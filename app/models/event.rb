# frozen_string_literal: true

require "securerandom"

class Event < ApplicationRecord
  belongs_to :promoter

  has_one :quote, dependent: :destroy

  validates :start_date, :end_date, :name, :attendance_estimate, presence: true
  validates :attendance_estimate, numericality: { only_integer: true, greater_than: 0 }

  before_create :generate_token

  def create_quote!
    Quote.create!(event: self, price: Quote.base_price(attendance_estimate))
  end

  private

  def generate_token
    self.token = SecureRandom.hex(4) if token.blank?
  end

  def valid_date_range
    return if end_date.blank? || start_date.blank?

    errors.add(:end_date, "must be after the start date") if end_date < start_date
  end
end
