class ItemsController < ApplicationController
  before_action :verify_items_selected, only: %i[bulk_destroy]

  def new
    @inventory = Inventory.find(params[:inventory_id])
    @item = @inventory.items.new
    @fields = @inventory.fields.where(is_displayed: true)
  end

  def create
    @inventory = Inventory.find(params[:inventory_id])
    @item = @inventory.items.new
    
    if @item.save
      flash[:success] = "Item created successfully"
    else
      flash[:warning] = "Something went wrong"
    end
    redirect_back fallback_location: inventory_path(@inventory), status: :see_other
  end

  def show
    @item = Item.find(params[:id])
    @inventory = @item.inventory
    @fields = @inventory.fields.where(is_displayed: true)
    @values_hash = FieldValue
                    .where(field_id: @fields.map(&:id), item_id: @item.id)
                    .map { |fieldValue| [fieldValue.field_id, fieldValue.value] }
                    .to_h
  end

  def bulk_destroy
    Item.where(id: params[:items_ids]).destroy_all

    flash[:success] = "Successfully deleted items"
    redirect_back fallback_location: root_path, status: :see_other
  end

  private

    def verify_items_selected
      return if params[:items_ids].present?
      redirect_back fallback_location: root_path, alert: "No users selected", status: :see_other
    end
end