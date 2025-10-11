# frozen_string_literal: true

class Promoter < ApplicationRecord
  has_many :events, dependent: :destroy
end
