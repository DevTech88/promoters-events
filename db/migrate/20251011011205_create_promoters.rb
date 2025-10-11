# frozen_string_literal: true

class CreatePromoters < ActiveRecord::Migration[8.0]
  def change
    create_table :promoters do |t|
      t.string :first_name
      t.string :last_name
      t.string :email

      t.timestamps
    end
  end
end
