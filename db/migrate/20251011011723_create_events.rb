class CreateEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :events do |t|
      t.string :name
      t.date :start_date
      t.date :end_date
      t.integer :attendance_estimate
      t.references :promoter, null: false, foreign_key: true

      t.timestamps
    end
  end
end
