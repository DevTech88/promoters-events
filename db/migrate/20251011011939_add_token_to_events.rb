class AddTokenToEvents < ActiveRecord::Migration[8.0]
  def change
    add_column :events, :token, :string
  end
end
