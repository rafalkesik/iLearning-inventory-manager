class RenameTypeColumnInFields < ActiveRecord::Migration[7.1]
  def change
    rename_column :fields, :type, :field_type
  end
end
