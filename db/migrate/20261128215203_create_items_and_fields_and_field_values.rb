class CreateItemsAndFieldsAndFieldValues < ActiveRecord::Migration[7.1]
  def change
    create_table :items do |t|
      t.references :inventory, foreign_key: true, null: false
      t.timestamps
    end

    create_table :fields do |t|
      t.string :title, null: false
      t.text :description
      t.boolean :is_displayed, null: false, default: true
      t.integer :type, null: false, default: 0
      t.references :inventory, foreign_key: true, null: false
      t.timestamps
    end
    add_index :fields, :title, unique: true

    create_table :field_values do |t|
      t.text :value
      t.references :field, foreign_key: true, null: false
      t.references :item, foreign_key: true, null: false
      t.timestamps
    end
    add_index :field_values, [:field_id, :item_id], unique: true
  end
end
