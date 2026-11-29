class FieldsController < ApplicationController
  def move
    inventory = Inventory.find(params[:inventory_id])

    inventory.with_lock do
      field = inventory.fields.find(params[:id])
      field.insert_at(params.require(:position).to_i)
    end

    head :no_content
  end
end