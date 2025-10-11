# frozen_string_literal: true

require "rails_helper"

RSpec.describe Promoter, type: :model do
  subject { build(:promoter) }

  describe "associations" do
    it { is_expected.to have_many(:events).dependent(:destroy) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:first_name) }
    it { is_expected.to validate_presence_of(:last_name) }
    it { is_expected.to validate_presence_of(:email) }
    it { is_expected.not_to allow_value("invalid_email").for(:email) }

    describe "unique email validation" do
      before { create(:promoter, email: "john.doe@example.com") }
      it "is not valid with a duplicate email" do
        duplicate_promoter = build(:promoter, email: "john.doe@example.com")
        expect(duplicate_promoter).not_to be_valid
      end
    end
  end
end
