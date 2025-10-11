class CreateQuotes < ActiveRecord::Migration[8.0]
  def change
    create_table :quotes do |t|
      t.decimal :price
      t.references :event, null: false, foreign_key: true

      t.timestamps
    end
  end
end
