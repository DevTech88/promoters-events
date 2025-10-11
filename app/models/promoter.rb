# frozen_string_literal: true

class Promoter < ApplicationRecord
  has_many :events, dependent: :destroy

  def full_name
    "#{first_name} #{last_name}"
  end
  alias name full_name
end
