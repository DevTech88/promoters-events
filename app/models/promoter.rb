# frozen_string_literal: true

class Promoter < ApplicationRecord
  has_many :events, dependent: :destroy

  validates :first_name, :last_name, :email, presence: true
  validates :email, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }

  def full_name
    "#{first_name} #{last_name}"
  end
  alias name full_name
end
