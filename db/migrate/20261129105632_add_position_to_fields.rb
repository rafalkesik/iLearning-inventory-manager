class AddPositionToFields < ActiveRecord::Migration[7.1]
  def change
    add_column :fields, :position, :integer
    add_index :fields, [:inventory_id, :position], unique: true
  end
end
